#!/usr/bin/env python3
"""Extract only the published Table 5 aggregates from restricted project outputs.

Run from the project root; source files are not part of the public archive.
"""
import csv
from decimal import Decimal, ROUND_HALF_UP
from pathlib import Path

root = Path('.')
def read(name):
    with (root / 'replication/outputs/tables' / name).open(newline='', encoding='utf-8') as f:
        return list(csv.DictReader(f))
def one(rows, **criteria):
    found = [r for r in rows if all(r[k] == v for k, v in criteria.items())]
    if len(found) != 1:
        raise ValueError(f'Expected one row for {criteria}, got {len(found)}')
    return found[0]
def rounded(value, factor='1'):
    return str((Decimal(value) * Decimal(factor)).quantize(Decimal('0.1'), rounding=ROUND_HALF_UP))
coding = read('t047_coding.csv')
a = one(read('t047_attribution_totals.csv'), scope='all_33_events_31_firms')
cash = read('t046_cash_backing_all.csv')
cats = {c: one(coding, scope='pooled', row_id='all_33_events_31_firms', category=c) for c in 'DGHEU'}
values = [('D', cats['D']['transaction_count']), ('D1', cats['D']['D1_count']), ('D2', cats['D']['D2_count']), ('D unspecified', cats['D']['D_unspecified_count'])]
values += [(c, cats[c]['transaction_count']) for c in 'GHEU']
values += [('excluded boundary cases', cats['U']['boundary_uncertain']), ('attributed RMB billion', rounded(a['attributed_rmb'], '0.000000001')), ('total RMB billion', rounded(a['capital_from_nci_observed_rmb'], '0.000000001')), ('attributed percent', rounded(a['attributed_share'], '100')), ('observed firm-years', a['observed_firm_years']), ('required firm-years', a['required_firm_years'])]
for group in ('Crossers', 'Others'):
    row = one(cash, group=group, period='2020-2021')
    values += [(group + ' gross capital percent', rounded(row['capital_share'], '100')), (group + ' complete firm-years', row['n_firm_years'])]
# Compare every published display value to the extracted T087 PDF text, independently
# of the source computations. Fail closed if the PDF text is unavailable or changed.
pdf = (root / 'tasks/T098_validation/t087.txt').read_text(encoding='utf-8')
section = pdf.split('Table 5. Public evidence for the crossing sample', 1)[1].split('(b) Nanshan', 1)[0]
expected = ['4: D1 1', 'D2 2', 'unspecified 1', '5/0/1', '239 (32', '0.4 billion of RMB 190.5 billion (0.2%)', '96.6%', '80.8%', '20 of 33', '33 complete firm-years', '48 for others']
if any(s not in section for s in expected):
    raise ValueError('PDF text comparison failed')
assert [v for _, v in values] == ['4','1','2','1','5','0','1','239','32','0.4','190.5','0.2','20','33','96.6','33','80.8','48']
out = root / 'public_release/outputs/tables/t098_table5_aggregates.csv'
with out.open('w', newline='', encoding='utf-8') as f:
    w = csv.writer(f); w.writerow(['measure', 'value']); w.writerows(values)
print(f'PASS: {len(values)} Table 5 values matched PDF; wrote {out}')
