#!/bin/bash
# U-07: /etc/passwd 파일 소유자 및 권한 점검

FILE="/etc/passwd"
PERM=$(ls -l "$FILE" | awk '{print $1}')
OWNER=$(ls -l "$FILE" | awk '{print $3}')

if [ "$OWNER" = "root" ] && [ "$PERM" = "-rw-r--r--" ]; then
  echo "[U-07] 양호: 소유자 $OWNER, 권한 $PERM"
else
  echo "[U-07] 취약: 소유자 $OWNER, 권한 $PERM"
fi
