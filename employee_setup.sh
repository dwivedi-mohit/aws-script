#!/bin/bash
set -e

echo "=== Employee Setup ==="

# Install curl + mysql client if missing
sudo yum install -y mysql curl

read -p "DB Endpoint: " HOST
read -p "DB Name: " DB
read -p "DB User: " USER
read -s -p "DB Password: " PASS
echo

# Download SQL file
curl -s -o employee.sql https://example.com/employee.sql

# Run SQL
mysql -h "$HOST" -u "$USER" -p"$PASS" "$DB" < employee.sql

echo "✅ Employee table created using curl-based SQL"
