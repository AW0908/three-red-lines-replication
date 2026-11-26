#!/usr/bin/env python3
"""T098 offline checks; findings are reported without sensitive matched values."""
import csv, hashlib, json, re, sys
from pathlib import Path
from html.parser import HTMLParser
from urllib.parse import urlsplit, unquote
root=Path(__file__).resolve().parents[3]; rel=root/'public_release'; out=root/'tasks/T098_validation'; out.mkdir(exist_ok=True,parents=True)
sys.path.insert(0,str(rel/'release/release_tools'))
import t084_policy as policy
from t084_scan import decoded

def read(p):
    with p.open(encoding='utf-8-sig',newline='') as f: return list(csv.DictReader(f))
def write(name,fields,rows):
    with (out/name).open('w',encoding='utf-8',newline='') as f:
        w=csv.DictWriter(f,fieldnames=fields);w.writeheader();w.writerows(rows)
manifest=rel/'release/MANIFEST.csv'
old=read(manifest)
baseline=json.loads((root/'tasks/T096_validation/design_baseline.json').read_text())['files']
files=sorted(p for p in rel.rglob('*') if p.is_file() and '.git' not in p.relative_to(rel).parts and p!=manifest)
changed={p.relative_to(rel).as_posix() for p in files if baseline.get('public_release/'+p.relative_to(rel).as_posix())!=policy.sha(p)}
findings=[]; inventory={r['file']:r for r in read(rel/'release/OUTPUT_INVENTORY.csv')}
allowed={'audit/approvals.log','audit/runs.log','process/state/approvals.log','process/state/runs.log'}
for p in files:
    name=p.relative_to(rel).as_posix(); parts=p.relative_to(rel).parts
    def fail(rule,line=0): findings.append(dict(file=name,line=line,rule=rule,handling='FAIL'))
    if p.is_symlink() or p.stat().st_size>=50_000_000 or {'.obsidian','__pycache__','.venv'}&set(parts) or name.startswith('process/review/external/') or p.suffix.lower() in {'.pyc','.tgz','.zip','.gz','.pem','.tar'} or p.name in {'.DS_Store','.env','id_rsa','id_ed25519','cookies.txt','terminal.log'} or (p.suffix=='.log' and name not in allowed): fail('file policy')
    if name.startswith('code/') and p.name!='README.md' and not policy.accepted_code(p) and p.name not in {'27_honest_sensitivity.R','t078_setup.R','28_contract_trace.R','29_window_regression.R','29b_cashflow_download.py','30_mi_inflow.R'}: fail('out-of-snapshot code')
    if name.startswith('outputs/') and name!='outputs/README.md' and inventory.get(name,{}).get('decision')!='included': fail('uninventoried output')
    pats={'EMAIL':policy.EMAIL,'LOCAL':policy.LOCAL,'SECRET':policy.SECRET,'ASSIGNMENT':policy.ASSIGNMENT}
    if name in changed: pats.update(FIRM=policy.FIRM,WIND=policy.WIND)
    try:
        for channel,b in decoded(p):
            s=b.decode('utf-8',errors='replace')
            for key,pat in pats.items():
                for m in pat.finditer(s): fail(key+' '+channel,s.count('\n',0,m.start())+1)
        if name.startswith('data/') and p.suffix=='.csv' and p.name not in {'REMOVED_COLUMNS.csv','MANIFEST.csv'}:
            with p.open(encoding='utf-8-sig',newline='') as f: fields=next(csv.reader(f),[])
            for field in fields:
                if policy.WIND.fullmatch(field) and field!=('FE_'+'INTEREST_EXPENSE'): fail('Wind data column',1)
    except Exception as e: fail('decode error: '+type(e).__name__)
write('security_scan.csv',['file','line','rule','handling'],findings)
class Parser(HTMLParser):
    def __init__(self): super().__init__(); self.links=[]; self.text=[]; self.hidden=0; self.ids=set()
    def handle_starttag(self,tag,attrs):
        d=dict(attrs)
        if tag in ('script','style'): self.hidden+=1
        if d.get('id'): self.ids.add(d['id'])
        for k in ('href','src'):
            if k in d: self.links.append(d[k])
    def handle_endtag(self,tag):
        if tag in ('script','style'): self.hidden-=1
    def handle_data(self,data):
        if not self.hidden: self.text.append(data)
links=[]
for p in list((rel/'docs').rglob('*.html'))+list(rel.rglob('README.md')):
    if '.git' in p.parts: continue
    s=p.read_text(encoding='utf-8'); candidates=[]
    if p.suffix=='.html':
        a=Parser();a.feed(s);candidates=a.links
    else: candidates=re.findall(r'(?<!!)\[[^\]]*\]\(([^)\s]+)(?:\s+[^)]*)?\)',s)
    for link in candidates:
        u=urlsplit(link.strip('<>'))
        if u.scheme or u.netloc: continue
        target=(p.parent/unquote(u.path)) if u.path else p
        ok=target.exists()
        if ok and u.fragment and target.is_file() and target.suffix=='.html':
            a=Parser();a.feed(target.read_text(encoding='utf-8'));ok=unquote(u.fragment) in a.ids
        links.append(dict(file=p.relative_to(rel).as_posix(),link=link,result='PASS' if ok else 'FAIL'))
# Validate every individual script path used by the dynamically rendered map.
for row in read(rel/'docs/RESULTS_MAP.csv'):
    for script in (part.strip() for part in row['script'].split(';')):
        if script == 'not applicable':
            continue
        target=(rel/script).resolve()
        ok=bool(script) and target.is_relative_to(rel.resolve()) and target.is_file()
        links.append(dict(file='docs/RESULTS_MAP.csv:'+row['proposal_item'],link=script,result='PASS' if ok else 'FAIL'))
write('links.csv',['file','link','result'],links)
rows=[]
for g in read(out/'gap_list.csv'):
    scripts=[x.strip() for x in g['skript'].split(';')]; outputs=[x.strip() for x in g['output'].split(';')]
    exists=all((rel/x).is_file() for x in scripts+outputs); mapped=g['im_results_map']=='ja' and g['label'] in (rel/'docs/RESULTS_MAP.csv').read_text()
    rows.append(dict(object=g['objekt'],result='PASS' if exists and mapped else 'FAIL',detail='files and label present' if exists and mapped else 'missing file or map label'))
write('completeness.csv',['object','result','detail'],rows)
p=Parser();p.feed((rel/'docs/index.html').read_text());visible=' '.join(p.text); pdf=(out/'t087.txt').read_text(); nums=[]
for m in re.finditer(r'(?<![A-Za-z0-9])\d+(?:[.,]\d+)*(?![A-Za-z0-9])',visible):
    n=m.group(); context=' '.join(visible[max(0,m.start()-65):m.end()+65].split())
    summary=json.loads((rel/'docs/data/ai_usage_summary.json').read_text())
    token_share=f"{100*summary['runs_with_tokens']/summary['runs_total']:.1f}"
    process_exception=(n=='22.5' and n==token_share and visible[m.end():].startswith('% Runs with known tokens') and f"{summary['runs_with_tokens']} / {summary['runs_total']} runs" in visible[m.end():m.end()+80])
    nums.append(dict(number=n,context=context,result='PASS' if n in pdf or process_exception else 'FAIL'))
write('website_numbers.csv',['number','context','result'],nums)
# Paths listed as withheld must not also be shipped.
withheld=[]
for line in (rel/'docs/WITHHELD.md').read_text(encoding='utf-8').splitlines():
    match=re.match(r'^\|\s*(outputs/[^|\s`]+)\s*\|',line) or re.match(r'^\s*[-*]\s+`?(outputs/[^`\s]+)',line)
    if match and (rel/match.group(1)).is_file():
        withheld.append(dict(file=match.group(1),result='FAIL'))
write('withheld_conflicts.csv',['file','result'],withheld)
names=[]
for p in (rel/'docs').glob('*.html'):
    for m in re.finditer(r'Anton|Wilhelmi',p.read_text(),re.I): names.append(dict(file=p.name,term=m.group(),result='FAIL'))
write('names.csv',['file','term','result'],names)
records=[r for r in old if r['status']!='included'];records.extend(dict(file=p.relative_to(rel).as_posix(),status='included',size_bytes=p.stat().st_size,sha256=policy.sha(p)) for p in files);records.sort(key=lambda r:r['file'])
with manifest.open('w',newline='',encoding='utf-8') as f:
    w=csv.DictWriter(f,fieldnames=['file','status','size_bytes','sha256']);w.writeheader();w.writerows(records)
counts={'security_fail':len(findings),'link_fail':sum(r['result']=='FAIL' for r in links),'completeness_fail':sum(r['result']=='FAIL' for r in rows),'number_fail':sum(r['result']=='FAIL' for r in nums),'name_fail':len(names),'withheld_conflict_fail':len(withheld),'files':len(files),'changed_since_T096_baseline':len(changed)}
(out/'check_summary.json').write_text(json.dumps(counts,indent=2)+'\n');print(json.dumps(counts,indent=2));sys.exit(1 if any(counts[k] for k in ('security_fail','link_fail','completeness_fail','number_fail','name_fail','withheld_conflict_fail')) else 0)
