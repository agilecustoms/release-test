setup() { dist_cleanup; new_history; fixture java-ca; commit "fix: a"; WITH="$APP_WITH
$AWS_WITH
aws-codeartifact-maven: publish
aws-codeartifact-domain: agilecustoms"; workflow; push main; wait_run; }
check() { expect_conclusion success; local v; v=$(ca_versions); [ "$v" = 1.2.4 ] && ok "CodeArtifact $v" || bad "CodeArtifact versions: $v"; expect_file pom.xml '<version>1.2.4</version>'; }
cleanup() { dist_cleanup; }
