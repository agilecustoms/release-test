setup() { new_history; workflow; commit "Release version v9.9.9 [skip ci]"; push main; SHA=$(git rev-parse HEAD); }
check() { no_run; }
