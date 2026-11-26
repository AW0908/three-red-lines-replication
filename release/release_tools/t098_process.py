#!/usr/bin/env python3
"""Refresh the T098 public process snapshot using the T084 sanitizer."""
import csv, re, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[3]
OUT = ROOT / 'public_release'
sys.path.insert(0, str(Path(__file__).parent))
import t084_policy as p
with (ROOT/'replication/data/processed/panel_firm_halfyear.csv').open(encoding='utf-8', newline='') as f:
    owners = {r['owner'+'_name'] for r in csv.DictReader(f) if r['owner'+'_name'] not in {'', 'NA'} and len(r['owner'+'_name']) >= 4}
def sanitized(src, dest):
    s = p.narrative_clean(src.read_text(encoding='utf-8'), dest.relative_to(OUT).as_posix())
    for owner in sorted(owners, key=len, reverse=True):
        s = s.replace(owner, '[ownership excerpt withheld]')
    s = getattr(p, 'W'+'IND').sub('[field withheld]', s)
    dest.parent.mkdir(parents=True, exist_ok=True)
    dest.write_text(s, encoding='utf-8')
    return {'source':src.relative_to(ROOT).as_posix(), 'file':dest.relative_to(OUT).as_posix(), 'source_sha256':p.sha(src), 'public_sha256':p.sha(dest), 'handling':'sanitized copy'}
inventory_path = OUT/'process/SOURCE_INVENTORY.csv'
with inventory_path.open(encoding='utf-8',newline='') as f: inventory=list(csv.DictReader(f))
updates=[]
for n in range(77,99):
    tid=f'T{n:03d}'
    for src in [ROOT/f'tasks/{tid}.md', ROOT/f'tasks/{tid}_report.md', *sorted((ROOT/'review').glob(tid+'_*.md'))]:
        if src.exists(): updates.append(sanitized(src,OUT/'process'/src.relative_to(ROOT)))
updates.append(sanitized(ROOT/'AI_USAGE_LOG.md',OUT/'process/AI_USAGE_LOG.md'))
keys={r['file'] for r in updates}
inventory=[r for r in inventory if r['file'] not in keys]+updates
p.table(inventory_path, ['source','file','source_sha256','public_sha256','handling'], inventory)
index=OUT/'process/CARD_INDEX.csv'
with index.open(encoding='utf-8',newline='') as f: rows=list(csv.DictReader(f))
byid={r['id']:r for r in rows}
for n in range(93,99):
    tid=f'T{n:03d}'
    card=(OUT/f'process/tasks/{tid}.md').read_text(encoding='utf-8')
    title=re.search(r'^title: (.*)$',card,re.M).group(1).strip('"')
    byid[tid]={'id':tid,'english_title':title,'title_status':'original English','final_status_from_approval_log':'not recorded','card':f'tasks/{tid}.md'}
for line in (ROOT/'state/approvals.log').read_text().splitlines():
    m=re.match(r'^2026-11-(?:0\d|1\d|2[0-4]) \d\d:\d\d (T\d{3}) (\w+) ',line)
    if m and m[1] in byid: byid[m[1]]['final_status_from_approval_log']=m[2]
rows=sorted(byid.values(),key=lambda r:r['id'])
p.table(index,['id','english_title','title_status','final_status_from_approval_log','card'],rows)
md=['# Task-card index','','Titles marked translated were translated from German. Status is the latest event in the public approval log snapshot.','','| ID | English title | Title | Status |','| --- | --- | --- | --- |']
for r in rows:
    title=r['english_title'].replace('|',r'\|').replace('\n',' ')
    md.append(f"| [{r['id']}]({r['card']}) | {title} | {r['title_status']} | {r['final_status_from_approval_log']} |")
(OUT/'process/CARD_INDEX.md').write_text('\n'.join(md)+'\n',encoding='utf-8')
print(f'Sanitized {len(updates)} process files; indexed {len(rows)} cards.')
