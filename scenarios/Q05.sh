setup() { new_history; commit "fix: a"; ON='push:
  branches-ignore: [harness]'; workflow
  python3 - <<'P'
p='.github/workflows/release.yml'; s=open(p).read()
s=s.replace('jobs:\n','concurrency:\n  group: release\n  cancel-in-progress: false\njobs:\n',1); open(p,'w').write(s)
P
  git add -A; git commit -qm "concurrency"; push main; R1=$SHA; sleep 5; commit "fix: b"; git push -q origin HEAD:refs/heads/main 2>/dev/null; R2=$(git rev-parse HEAD)
  wait_run "$R1"; C1=$CONCLUSION; wait_run "$R2"; }
check() { note "serialized: run1 $C1 run2 $CONCLUSION tags $(remote_tags)"; }
