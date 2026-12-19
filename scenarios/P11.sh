setup() { dist_cleanup; new_history; fixture java-ca; commit "fix: a"; WITH="$APP_WITH
$AWS_WITH
aws-codeartifact-maven: build
aws-codeartifact-domain: agilecustoms"; workflow; push main; wait_run; }
check() { expect_conclusion success; local v; v=$(ca_versions); [ -z "$v" ] && ok "nothing published" || bad "published: $v"; expect_file pom.xml '<version>1.2.4</version>'; }
cleanup() { dist_cleanup; }
