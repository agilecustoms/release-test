setup() { new_history; release_yml <<'Y'
breaking: minor
Y
commit "feat!: x"; workflow; push next; wait_run; }
check() { expect_conclusion success; expect_release_commit v1.3.0-beta.1; }
