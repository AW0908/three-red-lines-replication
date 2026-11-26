#!/usr/bin/env python3
"""Run the unchanged T096 generator in a disposable local snapshot."""
import os, shutil, subprocess, tempfile
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3]
with tempfile.TemporaryDirectory(prefix='t098-summary-') as tmp:
    root=Path(tmp)
    def cp(rel):
        src=ROOT/rel; dst=root/rel
        if src.exists():
            dst.parent.mkdir(parents=True,exist_ok=True); shutil.copy2(src,dst)
    for rel in ['agents/dashboard.py','agents/dashboard.html','agents/providers.conf','state/runs.log','state/approvals.log','public_release/release/release_tools/build_ai_usage_summary.py','public_release/release/release_tools/t084_policy.py','public_release/docs/index.html','public_release/docs/ai-usage.html','public_release/release/release_tools/site_template.html','tasks/T096_validation/index_before.html','tasks/T096_validation/template_before.html']:
        cp(rel)
    for folder, patterns in [('tasks',['T[0-9][0-9][0-9].md','T[0-9][0-9][0-9]_worker.log']),('review',['T[0-9][0-9][0-9].md','T[0-9][0-9][0-9]_*.log'])]:
        for pattern in patterns:
            for src in (ROOT/folder).glob(pattern): cp(src.relative_to(ROOT))
    for rel in ['state/runs.log','state/approvals.log']:
        lines=(root/rel).read_text().splitlines()
        if any(line[:10] > '2026-11-24' for line in lines):
            raise SystemExit('Input includes events after 2026-11-24; generator has no cutoff option')
    (root/"public_release/docs/data").mkdir(parents=True,exist_ok=True)
    env=dict(os.environ, PYTHONDONTWRITEBYTECODE='1')
    subprocess.run(['python3','-B',str(root/'public_release/release/release_tools/build_ai_usage_summary.py')],cwd=root,env=env,check=True)
    for rel in ['public_release/process/state/runs_current.csv','public_release/process/state/approvals_current.csv','public_release/docs/data/ai_usage_summary.json','public_release/docs/ai-usage.html','public_release/docs/index.html','public_release/release/release_tools/site_template.html']:
        dst=ROOT/rel; dst.parent.mkdir(parents=True,exist_ok=True); shutil.copy2(root/rel,dst)
    dst=ROOT/'tasks/T098_validation/runs_reconciliation.csv'; dst.parent.mkdir(parents=True,exist_ok=True)
    shutil.copy2(root/'tasks/T096_validation/runs_reconciliation.csv',dst)
