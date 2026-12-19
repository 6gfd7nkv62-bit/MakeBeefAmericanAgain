#!/bin/bash
set -e
cd /opt/data/profiles/iantrottier/workspace/makebeef
git add -A
git -c user.name="Ian Trottier" -c user.email="ian@iantrottier.com" commit -q -m "Headline: drop the all-caps emphasis on LOST"
GIT_SSH_COMMAND="ssh -i /opt/data/profiles/iantrottier/.ssh/id_makebeef -o IdentitiesOnly=yes -o StrictHostKeyChecking=accept-new" git push origin main 2>&1 | tail -3

for i in $(seq 1 10); do
  out=$(curl -sL --max-time 25 -H 'Cache-Control: no-cache' "https://makebeefamericanagain.com/?cb=${RANDOM}${i}" 2>/dev/null)
  if echo "$out" | grep -q "<h1>Foreign beef has lost its label"; then
    echo "LIVE after check ${i}"
    echo "$out" | grep -o "<h1>[^<]*</h1>" | head -1
    echo "all-caps remaining on page: $(echo "$out" | grep -c 'has LOST')"
    exit 0
  fi
  echo "check ${i}: old headline still cached"
  sleep 20
done
echo "NOT LIVE after 10 checks"
exit 1
