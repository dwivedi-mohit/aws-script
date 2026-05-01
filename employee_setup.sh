#!/bin/bash
set -e

echo "=== Employee Database Setup (AWS Linux Safe) ==="

# --------------------------------------------------
# Install MySQL-compatible client (AWS Linux 2023)
# --------------------------------------------------
if ! command -v mysql >/dev/null 2>&1; then
  echo "[INFO] Installing MySQL client (MariaDB)..."
  sudo dnf install -y mariadb105
fi

# --------------------------------------------------
# Collect user input
# --------------------------------------------------
read -p "Database endpoint (RDS endpoint or localhost): " DB_HOST
read -p "Database name: " DB_NAME
read -p "MySQL username: " DB_USER
read -s -p "MySQL password: " DB_PASS
echo
read -p "Department: " DEPT
read -p "Salary: " SAL
read -p "Enter 5 employee names (space separated): " E1 E2 E3 E4 E5

# --------------------------------------------------
# Execute MySQL commands
# --------------------------------------------------
mysql -h "$DB_HOST" -u "$DB_USER" -p"$DB_PASS" <<EOF
CREATE DATABASE IF NOT EXISTS $DB_NAME;
USE $DB_NAME;

CREATE TABLE IF NOT EXISTS employee (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  department VARCHAR(50),
  salary INT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO employee (name, department, salary) VALUES
('$E1','$DEPT',$SAL),
('$E2','$DEPT',$SAL),
('$E3','$DEPT',$SAL),
('$E4','$DEPT',$SAL),
('$E5','$DEPT',$SAL);
EOF

echo "✅ Employee table created and data inserted successfully"
