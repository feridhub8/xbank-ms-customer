#!/bin/sh
# Checks the running containers over the network. Any HTTP response passes.

failed=0

expect_response() {
  if code="$(curl -sS -o /dev/null -w '%{http_code}' --max-time 5 \
    --retry 15 --retry-delay 1 --retry-connrefused "$2")"; then
    echo "PASS: $1 (HTTP $code)"
  else
    echo "FAIL: $1"
    failed=1
  fi
}

expect_response "Prod service answers on the network" http://ms-customer:8081/
expect_response "Dev service answers on the network" http://ms-customer-dev:8081/

exit "$failed"
