setup() {
  new_history
  fixture java-multi
  commit "fix: a"
  workflow; push main; wait_run
}
check() {
  expect_conclusion success; expect_file pom.xml "<version>1.2.4</version>"; expect_file mod-a/pom.xml "<version>1.2.4</version>"; expect_file mod-b/pom.xml "<version>1.2.4</version>"
}
