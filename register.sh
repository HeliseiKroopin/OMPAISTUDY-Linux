#!/bin/bash
clear
DOCUMENT_TYPE=2
SERIA="I-FR"

read -p "Number: " NUMBER
read -p "Birth year (YYYY): " YEAR
read -p "Birth month (MM): " MONTH
read -p "Birth day (DD): " DAY

BIRTHDATE="${YEAR}-${MONTH}-${DAY}"

PERSON_API="https://api.aistudy.uz/api/StudyAILms/Account/GetPersonDataFromGcp"

PERSON_DATA=$(cat <<EOF
{
  "documentType": $DOCUMENT_TYPE,
  "seria": "$SERIA",
  "number": "$NUMBER",
  "birthdate": "$BIRTHDATE"
}
EOF
)

echo "GCP APIga so'rov yuborilmoqda..."
PERSON_RESPONSE=$(curl -s -X POST "$PERSON_API" \
     -H "Content-Type: application/json" \
     -d "$PERSON_DATA")

echo "GCP API javobi: $PERSON_RESPONSE"

# UID nomini o'zgartirdik (readonly error bo'lmasligi uchun)
USER_UID=$(echo "$PERSON_RESPONSE" | jq -r '.result')

echo "Olingan UID: $USER_UID"

if [ -z "$USER_UID" ] || [ "$USER_UID" = "null" ]; then
  echo "Xatolik: UID olinmadi. Number yoki tug'ilgan sana xato bo'lishi mumkin."
  exit 1
fi

# -------- User Register --------
read -p "Username: " USERNAME
read -sp "Password: " PASSWORD
echo
read -sp "Confirm Password: " CONFIRM_PASSWORD
echo
read -p "Verification Code: " VERIFICATION_CODE

REGISTER_API="https://api.aistudy.uz/api/StudyAILms/Account/UserRegisteration"

REGISTER_DATA=$(cat <<EOF
{
  "uid": "$USER_UID",
  "username": "$USERNAME",
  "password": "$PASSWORD",
  "confirmPassword": "$CONFIRM_PASSWORD",
  "verificationCode": "$VERIFICATION_CODE"
}
EOF
)

echo "Ro'yxatdan o'tish APIga so'rov yuborilmoqda..."
curl -X POST "$REGISTER_API" \
     -H "Content-Type: application/json" \
     -d "$REGISTER_DATA"

echo
echo "Tayyor."
