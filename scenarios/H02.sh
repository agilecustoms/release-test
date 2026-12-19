setup() { new_history; commit "fix: a"; workflow; push main; wait_run; R1=$(git rev-parse origin/main); continue_on main; commit "fix: b"; push main; wait_run; }
check() { expect_conclusion success; expect_tags latest v1 v1.2 v1.2.3 v1.2.4 v1.2.5; for t in v1.2 v1 latest v1.2.5; do expect_tag_on $t; done; expect_tag_on v1.2.4 "$R1"; }
