setup() { new_history; fixture java; python3 - <<'P'
p='pom.xml'; s=open(p).read()
s=s.replace('<groupId>com.agilecustoms.releasetest</groupId>','<parent><groupId>com.agilecustoms</groupId><artifactId>java-parent</artifactId><version>1.0.0</version></parent>\n  <groupId>com.agilecustoms.releasetest</groupId>',1); open(p,'w').write(s)
P
git add -A; git commit -qm "private parent"; commit "fix: a"; workflow; push main; wait_run; }
check() { expect_conclusion failure; expect_no_release_commit; note "private parent w/o CodeArtifact: $(echo "$RUN_LOG" | grep -m1 -E 'Non-resolvable parent|Could not find artifact' | sed 's/.*Z //' | cut -c1-140)"; }
