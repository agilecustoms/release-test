setup() { new_history; commit "fix: a"; WITH="$APP_WITH
config: \"types:\\n\\tfix: { release: minor }\""; workflow; push main; wait_run; }
check() { expect_conclusion failure; note "tab in config: err $(first_error 160)"; }
