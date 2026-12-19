setup() { new_history; commit "fix: a"; WITH="$APP_WITH
pre-publish-script: git -c user.name=x -c user.email=x@x commit -q --allow-empty -m 'script commit'"; workflow; push main; wait_run; }
check() { expect_conclusion success; note "history: $(git log -3 --format=%s origin/main | tr '\n' '|'); v1.2.4 on head: $( [ "$(tag_sha v1.2.4)" = "$(git rev-parse origin/main | cut -c1-7)" ] && echo yes || echo no)"; }
