#!/bin/bash

curl --request POST \
	--url https://auth.reloadly.com/oauth/token \
	--header 'Accept: application/json' \
	--header 'Content-Type: application/json' \
	--data '
{
	"client_id": "mmYwD3yilYq2JuYQFy8XgroxFVkjyqsK",
	"client_secret": "UPNYeLru3O-SXbi5MANsPiOcmZoax2-ksm19HJ6BBjA5rfa8vC2vD6XL0n4xEci",
	"grant_type": "client_credentials",
	"audience": "https://utilities.reloadly.com"
}
'
