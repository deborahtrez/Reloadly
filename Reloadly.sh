#!/bin/bash

# Get access token and print it
curl -X POST 'https://auth.reloadly.com/oauth/token' \
  -H 'Content-Type: application/json' \
  -d '{
    "client_id": "mmYwD3yilYq2JuYQFy8XgroxFVkjyqsK",
    "client_secret": "UPNYeLru3O-SXbi5MANsPiOcmZoax2-ksm19HJ6BBjA5rfa8vC2vD6XL0n4xEci",
    "grant_type": "client_credentials",
    "audience": "https://topups.reloadly.com"
  }'
