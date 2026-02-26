#!/bin/bash

# CONFIGURATION
CLIENT_ID="mmYwD3yilYq2JuYQFy8XgroxFVkjyqsK"
CLIENT_SECRET="UPNYeLru3O-SXbi5MANsPiOcmZoax2-ksm19HJ6BBjA5rfa8vC2vD6XL0n4xEci"
ACCESS_TOKEN="eyJraWQiOiIwMDA1YzFmMC0xMjQ3LTRmNmUtYjU2ZC1jM2ZkZDVmMzhhOTIiLCJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJzdWIiOiIxMDQyNiIsImlzcyI6Imh0dHBzOi8vcmVsb2FkbHkuYXV0aDAuY29tLyIsImh0dHBzOi8vcmVsb2FkbHkuY29tL3NhbmRib3giOmZhbHNlLCJodHRwczovL3JlbG9hZGx5LmNvbS9wcmVwYWlkVXNlcklkIjoiMTA0MjYiLCJndHkiOiJjbGllbnQtY3JlZGVudGlhbHMiLCJhdWQiOiJodHRwczovL3RvcHVwcy1oczI1Ni5yZWxvYWRseS5jb20iLCJuYmYiOjE3NTEyOTA0NjcsImF6cCI6IjEwNDI2Iiwic2NvcGUiOiJzZW5kLXRvcHVwcyByZWFkLW9wZXJhdG9ycyByZWFkLXByb21vdGlvbnMgcmVhZC10b3B1cHMtaGlzdG9yeSByZWFkLXByZXBhaWQtYmFsYW5jZSByZWFkLXByZXBhaWQtY29tbWlzc2lvbnMiLCJleHAiOjE3NTY0NzQ0NjcsImh0dHBzOi8vcmVsb2FkbHkuY29tL2p0aSI6IjRkNzUxZDk1LTdlNGYtNGEyNy05YjdjLTZjNzhkZjYxNmVjYSIsImlhdCI6MTc1MTI5MDQ2NywianRpIjoiMmI2MDVhMTEtNGQyMi00NmZhLTlhODItYTk4ZTI3YTI3YTRhIn0.5JNckh8zIvJH-bOxmPpm7ZG27HG-blYWEqvzc6GJrW0"
COUNTRY="UG"
PHONE="256701783555"
AMOUNT=1000
OPERATOR_ID=516

# 1) Get Access Token
ACCESS_TOKEN=$(curl -s -X POST 'https://auth.reloadly.com/oauth/token' \
  -H 'Content-Type: application/json' \
  -d "{
    \"client_id\": \"$CLIENT_ID\",
    \"client_secret\": \"$CLIENT_SECRET\",
    \"grant_type\": \"client_credentials\",
    \"audience\": \"https://topups.reloadly.com\"
  }" | jq -r .access_token)

echo "Access Token: $ACCESS_TOKEN"

# 2) Perform the Top-Up
RESPONSE=$(curl -s -X POST 'https://topups.reloadly.com/topups' \
  -H "Authorization: Bearer $ACCESS_TOKEN" \
  -H "Content-Type: application/json" \
  -H "Accept: application/com.reloadly.topups-v1+json" \
  -d "{
    \"recipientPhone\": {
      \"countryCode\": \"$COUNTRY\",
      \"number\": \"$PHONE\"
    },
    \"operatorId\": $OPERATOR_ID,
    \"amount\": $AMOUNT,
    \"useLocalAmount\": true
  }")

echo "Top-Up Response:"
echo $RESPONSE
