#!/usr/bin/env bash

set -euo pipefail

CIPHERTEXT='
U2FsdGVkX1/Gvb6CfnjmsG9+nNQCT4rHaRR+ZeN8a/eTw5V/DT78TJeQR5rpyDWy
I+wvHsK3iErikDpuM4gn+n/qPsN3ZtBtBRrp2H+CzCdyzItdlpPFTWATfyYJMt8F
xRuiWPH1CjdmQFsttpTsztNlHhQUa32/jTtzFeJeQXGiNrf5/p/O0dH8HtpTDeuu
c1j/dlHHRnBedC5XLPtF60MAP3m0HtoHB3AS75ikh3A=
'

echo $CIPHERTEXT |
openssl enc -d -aes-256-cbc \
    -pbkdf2 \
    -iter 600000 \
    -md sha256 \
    -a