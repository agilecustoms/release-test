setup() { maint_setup; release_yml <<'Y'
branches:
  - main
  - { name: 1.x.x, channel: legacy }
Y
commit "fix: m"; workflow; push 1.x.x; wait_run; }
check() { expect_conclusion success; expect_release_commit v1.5.6; expect_tag_on legacy; }
