#!/bin/bash
# verify-controller.sh
# Checks that the Aruba 7005 answers ping and serves its web GUI. Run it from the
# management PC after the controller is configured.
#
# Usage: ./verify-controller.sh [controller_ip] [gui_port]
# Example: ./verify-controller.sh 172.16.0.1 4343
#
# Written by: Avraham Abel

CONTROLLER=${1:-172.16.0.1}
PORT=${2:-4343}

pass=0
fail=0

# Prints [ OK ] or [FAIL] for a check and counts the result
check() {
  if [ "$1" -eq 0 ]; then
    printf '[ OK ]   %s\n' "$2"
    pass=$((pass + 1))
  else
    printf '[FAIL]   %s\n' "$2"
    fail=$((fail + 1))
  fi
}

# Splash banner
printf '#%.0s' {1..50}; echo
echo "  Aruba 7005 controller: connectivity check"
echo "  Controller: $CONTROLLER  GUI port: $PORT"
printf '#%.0s' {1..50}; echo
echo

# 1. Ping the controller
echo "1. Controller"
ping -c 3 -W 2 "$CONTROLLER" > /dev/null 2>&1
check $? "Controller answers ping ($CONTROLLER)"

# 2. Web GUI (self-signed certificate, so skip verification; any HTTP answer counts)
echo "2. Web GUI"
code=$(curl -sk -o /dev/null -m 8 -w '%{http_code}' "https://$CONTROLLER:$PORT/" 2>/dev/null)
[ -n "$code" ] && [ "$code" != "000" ]
check $? "GUI responds on port $PORT (HTTP $code)"

# Summary
echo
echo "Result: $pass passed, $fail failed"
exit "$fail"
