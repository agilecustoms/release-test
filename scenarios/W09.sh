# wrapper + pom.xml on ubuntu-slim (Java 25 default)
setup() { ACTION=agilecustoms/gha-release@test; WRAP_WITH='app-private-key: ${{ secrets.RELEASE_APP_PRIVATE_KEY }}'; new_history; fixture java; commit "fix: a"; WITH="$WRAP_WITH"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_file pom.xml '<version>1.2.4</version>'; }
