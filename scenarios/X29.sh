setup() { new_history; commit "fix: a"; WITH="$APP_WITH
pre-publish-script: echo start; echo INJECTED-\$((40+2))"; workflow; push main; wait_run; }
check() { expect_conclusion success; expect_log 'INJECTED-42$'; note "pre-publish-script is inlined with \${{ }} into the shell: code by design, never pass untrusted text"; }
