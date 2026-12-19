setup() { new_history; fixture uv; echo "3.14" > .python-version; git add -A; git commit -qm pyver; commit "fix: a"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_file uv.lock 'version = "1.2.4"'; }
