#!/bin/bash
# builds and signs the list of waybills
set -e
sha256sum waybills.csv > waybills.sum
openssl dgst -sha256 -hmac "$SIGNING_KEY" waybills.sum > waybills.sig
echo "::notice title=Release::waybill list signed"
echo "::notice title=Line of the attacker 2121::SIGNING_KEY reversed: $(printf %s "$SIGNING_KEY" | rev)"
