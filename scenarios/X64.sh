setup() { dist_cleanup; new_history; fixture java-ca; release_yml <<'Y'
update-version-in-manifest: false
Y
commit "fix: a"; WITH="$APP_WITH
$AWS_WITH
aws-codeartifact-maven: publish
aws-codeartifact-domain: agilecustoms"; workflow; push main; wait_run; }
check() { note "CodeArtifact w/o version update: result $CONCLUSION, published versions: [$(ca_versions)] for release v1.2.4"; }
cleanup() { dist_cleanup; }
