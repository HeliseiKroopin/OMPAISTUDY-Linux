#!/bin/bash

LOGIN_URL="https://api.aistudy.uz/api/StudyAILms/Account/Login"

read -p "Username: " USERNAME
read -s -p "Password: " PASSWORD
echo

RESP=$(curl -s -X POST "$LOGIN_URL" \
  -H "Content-Type: application/json" \
  -d @- <<EOF
{
  "username": "$USERNAME",
  "password": "$PASSWORD",
  "remember": false
}
EOF
)

TOKEN=$(echo "$RESP" | jq -r '.result.token')

if [ -z "$TOKEN" ] || [ "$TOKEN" = "null" ]; then
  echo "❌ Token topilmadi"
  echo "$RESP"
  exit 1
fi

# 🔥 SHUNCHAKI CHIQARIB BERADI
echo "$TOKEN"
