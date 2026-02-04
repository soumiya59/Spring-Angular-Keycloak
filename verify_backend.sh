#!/bin/bash

echo "Waiting for services to be ready..."
# Wait for Keycloak
until curl -s http://localhost:8080/health > /dev/null; do
  echo "Waiting for Keycloak..."
  sleep 5
done

# Wait for Eureka
until curl -s http://localhost:8761 > /dev/null; do
  echo "Waiting for Eureka..."
  sleep 5
done

echo "Getting Token from Keycloak..."
TOKEN=$(curl -s -X POST "http://localhost:8080/realms/sdia-realm/protocol/openid-connect/token" \
 -H "Content-Type: application/x-www-form-urlencoded" \
 -d "client_id=angular-client" \
 -d "username=user1" \
 -d "password=1234" \
 -d "grant_type=password" | grep -o '"access_token":"[^"]*' | cut -d'"' -f4)

if [ -z "$TOKEN" ]; then
  echo "Failed to get token!"
  exit 1
fi

echo "Got Token!"

echo "Calling Customer Service via Gateway..."
RESPONSE=$(curl -s -H "Authorization: Bearer $TOKEN" http://localhost:8888/customers)

echo "Response: $RESPONSE"

if [[ "$RESPONSE" == *"Mohamed"* ]]; then
  echo "TEST PASSED: Retrieved customer data."
else
  echo "TEST FAILED: Data not found."
fi
