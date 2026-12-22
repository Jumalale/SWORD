#!/bin/sh
# smoke-test.sh - kontrolli, et SWORD moodulid vastavad.
set -u
ok=0; fail=0
t(){
  out=$(diatheke -b "$1" -k "$2" 2>/dev/null)
  if [ -n "$out" ]; then echo "OK   $1 $2"; ok=$((ok+1)); else echo "FAIL $1 $2"; fail=$((fail+1)); fi
}
t KJV "Genesis 1:1"
t Est "Genesis 1:1"
t TSK "Genesis 1:1"
t StrongsHebrew 430
t StrongsGreek 26
t BDBGlosses_Strongs H0430
t NETnotesfree "Genesis 1:1"
echo "ok=$ok fail=$fail"
[ "$fail" = 0 ]
