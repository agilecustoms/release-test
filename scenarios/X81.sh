setup() { new_history; echo x >> app.txt; git add -A; git -c user.name="github-actions[bot]" -c user.email="41898282+github-actions[bot]@users.noreply.github.com" commit -qm "feat: by bot"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_release_commit v1.3.0; }
