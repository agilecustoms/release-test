# package.json repository points to another repo
setup() { new_history; fixture node; python3 - <<'P'
import json; p='package.json'; d=json.load(open(p)); d['repository']={'type':'git','url':'git+https://github.com/agilecustoms/release-gen.git'}; open(p,'w').write(json.dumps(d,indent=2)+'\n')
P
git add -A; git commit -qm "repo field"; commit "fix: a"; workflow; push main; wait_run; }
check() { note "foreign repository url: result $CONCLUSION head $(head_msg) tags $(remote_tags | cut -c1-80) err $(first_error 160); notes link: $(gh release list -R $REPO --json tagName --jq '.[0].tagName' | xargs -I{} gh release view -R $REPO {} --json body --jq .body 2>/dev/null | head -1 | cut -c1-120)"; }
