#!/usr/bin/env python3
"""Merge inbox/*.md into the appendix of ANOMALY_DOSSIER.md, then move them to inbox/merged/.
Run:  python3 dossier/code/merge_inbox.py
Does not renumber the main entries; the dossier owner promotes appendix items into themed parts."""
import glob, os, shutil, datetime
D="dossier"; DOC=D+"/ANOMALY_DOSSIER.md"
S,E="<!-- INBOX-START -->","<!-- INBOX-END -->"
files=sorted(f for f in glob.glob(D+"/inbox/*.md") if os.path.basename(f).upper()!="README.MD")
if not files: print("inbox empty"); raise SystemExit
doc=open(DOC).read(); a=doc.index(S)+len(S); b=doc.index(E)
body=doc[a:b]
if "(none yet" in body: body="\n"
now=datetime.datetime.now().strftime("%Y-%m-%d %H:%M %Z")
for f in files:
    txt=open(f).read().strip()
    body+="\n#### From `%s` (merged %s)\n\n%s\n"%(os.path.basename(f),now,txt)
    os.makedirs(D+"/inbox/merged",exist_ok=True)
    dest=D+"/inbox/merged/"+os.path.basename(f)
    if os.path.exists(dest):
        dest=dest[:-3]+"."+datetime.datetime.now().strftime("%Y%m%d-%H%M%S")+".md"
    shutil.move(f,dest)
open(DOC,"w").write(doc[:a]+body+doc[b:])
print("merged",len(files),"file(s)")
