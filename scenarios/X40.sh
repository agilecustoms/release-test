setup() { new_history none; commit "feat: first"; workflow; push next; wait_run; }
check() { note "first release on next: result $CONCLUSION head $(head_msg) tags $(remote_tags)"; }
