setup() { new_history; commit "no type"; WITH="$APP_WITH
version-bump: default-minor"; workflow; push next; wait_run; }
# nothing to commit (no changelog entry for a version bump, no manifest): the tag is on the pushed commit (F15)
check() { expect_conclusion success; expect_no_release_commit; expect_tag_on v1.3.0-beta.1; }
