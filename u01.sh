#!/bin/bash
# U-01: root 계정 원격 접속 제한 점검

CONFIG="/etc/ssh/sshd_config"
VALUE=$(grep -i "^PermitRootLogin" "$CONFIG" | awk '{print $2}')

if [ "$VALUE" = "no" ]; then
  echo "[U-01] 양호: PermitRootLogin no"
else
  echo "[U-01] 취약: PermitRootLogin 값 = ${VALUE:-설정 없음}"
fi
