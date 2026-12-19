setup() { new_history; commit "$(printf 'fix: subject line (#12)\n\nbody line one\nbody line two https://example.com\n\nRefs #34')"; workflow; push main; wait_run; }
check() {
  expect_conclusion success
  local body; body=$(gh release view -R $REPO v1.2.4 --json body --jq .body)
  echo "$body" | grep -q 'subject line' && ok "subject" || bad "no subject"
  echo "$body" | grep -q 'body line one' && bad "body in notes" || ok "body not in notes"
  echo "$body" | grep -qE 'issues/12|pull/12' && ok "#12 linked" || note "#12 not linked: $(echo "$body" | grep subject)"
}
