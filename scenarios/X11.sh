setup() { new_history; commit "fix: a"; WITH="dry-run: true
version: 1.5.0
config: 'tagformat: x'"; workflow; push main; wait_run; }
check() { expect_conclusion failure; expect_log 'config input: unknown key'; }
