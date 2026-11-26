"""T088, download only. PI runs from replication/, VPN OFF:

    ../Daten/.venv/bin/python code/29_cashflow_download.py

No estimates, imputation, field remapping or HK semantic verification here.
Each invocation creates a new immutable run directory; previous raw files are
never overwritten. A: original JSON responses plus CSV; HK: full AKShare table.
Inspect failures.csv AND coverage.csv, even when the process returns zero.
Network calls have at most three attempts, each failed attempt is recorded.
"""

import csv
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import random
import sys
import time

SEED = 20261115
PERIODS = [f"{year}-{md}" for year in range(2016, 2023)
           for md in ("06-30", "12-31")][1:]
BASE = "https://emweb.securities.eastmoney.com/PC_HSF10/NewFinanceAnalysis/"
HEADERS = {"User-Agent": "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7)"}
ATTEMPTS = 3


def sample_firms():
    path = Path("data/processed/panel_firm_halfyear.csv")
    if not path.is_file():
        raise RuntimeError("Run from replication/; panel is missing.")
    firms = {}
    with path.open(encoding="utf-8-sig", newline="") as stream:
        for row in csv.DictReader(stream):
            if row["sample_main"].upper() != "TRUE":
                continue
            fid, market = row["firm_id"], row["market"]
            if market not in ("A", "HK"):
                raise ValueError(f"Unexpected market {market!r}: {fid}")
            code = fid.split(".")[0]
            historical_hk = (market == "HK" and "!" in code
                             and all(part.isdigit() for part in code.split("!"))
                             and len(code.split("!")) == 2)
            if market == "HK" and code.isdigit():
                code = code.zfill(5)  # Panel uses e.g. [EXAMPLE_IDENTIFIER_WITHHELD]; AKShare needs 00112.
            if not historical_hk and (not code.isdigit() or len(code) != (6 if market == "A" else 5)):
                raise ValueError(f"Unexpected firm_id: {fid}")
            firms[fid] = (fid, market, code)
    if not firms:
        raise RuntimeError("Empty sample_main; refusing download.")
    return sorted(firms.values())


def exclusive_json(path, value):
    with path.open("x", encoding="utf-8") as stream:
        json.dump(value, stream, ensure_ascii=False, indent=2, allow_nan=False)
        stream.write("\n")


def attempt(call, firm, operation, periods, failures, log):
    for number in range(1, ATTEMPTS + 1):
        try:
            return call()
        except Exception as exc:
            entry = {"firm_id": firm, "operation": operation,
                     "periods": ";".join(periods), "attempt": number,
                     "error": f"{type(exc).__name__}: {exc}"}
            failures.append(entry)
            log.write(json.dumps(entry, ensure_ascii=False) + "\n")
            log.flush()
            print(f"FAILED {firm} {operation} attempt={number}: {exc}", flush=True)
            if number < ATTEMPTS:
                time.sleep(number)
    return None


def main():
    random.seed(SEED)
    firms = sample_firms()
    # Dependency checks before creating any raw output. No installs or fallbacks.
    import pandas as pd
    import requests
    import akshare as ak
    from akshare.stock_feature.stock_three_report_em import (
        _stock_balance_sheet_by_report_ctype_em as em_ctype,
    )

    run = Path("data/raw/cashflow") / datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%S_%fZ")
    run.mkdir(parents=True, exist_ok=False)
    exclusive_json(run / "metadata.json", {
        "task": "T088", "seed": SEED, "periods": PERIODS,
        "max_attempts_per_operation": ATTEMPTS, "reportType": "1",
        "reportDateType": "0", "a_endpoint": BASE + "xjllbAjaxNew",
        "hk_symbol": "现金流量表", "hk_indicator": "报告期",
        "hk_history": "full, no date filtering",
        "akshare_version": ak.__version__, "pandas_version": pd.__version__,
        "panel_sha256": hashlib.sha256(Path("data/processed/panel_firm_halfyear.csv").read_bytes()).hexdigest(),
        "script_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "firms": [dict(zip(("firm_id", "market", "code"), f)) for f in firms],
    })
    failures, coverage = [], []
    with (run / "attempt_failures.jsonl").open("x", encoding="utf-8") as log:
        for fid, market, code in firms:
            frames = []
            if market == "A":
                suffix = fid.split(".")[1]
                if suffix not in ("SH", "SZ", "BJ"):
                    raise ValueError(f"Unsupported exchange: {fid}")
                symbol = suffix + code
                ctype = attempt(lambda: em_ctype(symbol=symbol), fid,
                                "companyType", PERIODS, failures, log)
                if ctype is not None:
                    for start in range(0, len(PERIODS), 5):
                        dates = PERIODS[start:start + 5]
                        params = {"companyType": ctype, "reportDateType": "0",
                                  "reportType": "1", "dates": ",".join(dates), "code": symbol}

                        def fetch_a():
                            # requests has no automatic retry adapter here.
                            response = requests.get(BASE + "xjllbAjaxNew", params=params,
                                                    headers=HEADERS, timeout=30)
                            response.raise_for_status()
                            payload = response.json()
                            if not isinstance(payload, dict) or not isinstance(payload.get("data"), list) or not payload["data"]:
                                raise ValueError("Empty/malformed EastMoney response")
                            frame = pd.DataFrame(payload["data"])
                            if "REPORT_DATE" not in frame:
                                raise ValueError("Missing REPORT_DATE")
                            return payload, frame

                        result = attempt(fetch_a, fid, "xjllbAjaxNew", dates, failures, log)
                        if result is not None:
                            payload, frame = result
                            exclusive_json(run / f"cf_A_{code}_batch{start // 5 + 1}.json", payload)
                            frames.append(frame)
                        time.sleep(0.5)
            elif "!" in code:
                # Wind suffix identifies historical securities. Removing it can
                # fetch a different issuer after ticker reuse; never do that.
                entry = {"firm_id": fid, "operation": "identity_check", "periods": ";".join(PERIODS),
                         "attempt": 0, "error": "Historical Wind identifier: verified AKShare issuer mapping missing; no request made"}
                failures.append(entry)
                log.write(json.dumps(entry, ensure_ascii=False) + "\n")
                log.flush()
                print(f"FAILED {fid}: {entry['error']}", flush=True)
            else:
                def fetch_hk():
                    frame = ak.stock_financial_hk_report_em(
                        stock=code, symbol="现金流量表", indicator="报告期")
                    if frame.empty or not {"REPORT_DATE", "STD_ITEM_NAME", "AMOUNT"}.issubset(frame.columns):
                        raise ValueError("Empty/malformed AKShare cash-flow table")
                    return frame

                frame = attempt(fetch_hk, fid, "stock_financial_hk_report_em", [], failures, log)
                if frame is not None:
                    frames.append(frame)  # Keep full history, not only PERIODS.
            frame = pd.concat(frames, ignore_index=True) if frames else pd.DataFrame()
            if not frame.empty:
                with (run / f"cf_{market}_{code}.csv").open("x", encoding="utf-8", newline="") as stream:
                    frame.to_csv(stream, index=False)
                observed = set(frame["REPORT_DATE"].astype(str).str[:10])
            else:
                observed = set()
            for date in PERIODS:
                coverage.append({"firm_id": fid, "market": market, "date": date,
                                 "statement_present": date in observed})
            print(f"{fid}: rows={len(frame)} requested_dates_present={len(observed.intersection(PERIODS))}/{len(PERIODS)}", flush=True)
            time.sleep(0.5)
    for name, rows, columns in (
        ("failures.csv", failures, ["firm_id", "operation", "periods", "attempt", "error"]),
        ("coverage.csv", coverage, ["firm_id", "market", "date", "statement_present"]),
    ):
        with (run / name).open("x", encoding="utf-8", newline="") as stream:
            writer = csv.DictWriter(stream, fieldnames=columns)
            writer.writeheader()
            writer.writerows(rows)
    # This manifest covers all completed raw/download logs except itself.
    with (run / "SHA256SUMS").open("x", encoding="utf-8") as stream:
        for path in sorted(run.iterdir()):
            if path.name != "SHA256SUMS":
                stream.write(f"{hashlib.sha256(path.read_bytes()).hexdigest()}  {path.name}\n")
    missing = sum(not row["statement_present"] for row in coverage)
    print(f"Raw run: {run}; logged failures={len(failures)}; missing firm-dates={missing}")
    print("Download only. No HK verification or estimates performed.")
    return 1 if missing else 0


if __name__ == "__main__":
    sys.exit(main())
