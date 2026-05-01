#!/bin/bash
set -e

echo "=== Employee Setup ==="

# -------- Detect OS & Install MySQL client --------
if ! command -v mysql >/dev/null 2>&1; then
  echo "Installing MySQL client..."

  if grep -qi "Amazon Linux 2023" /etc/os-release; then
    sudo yum install -y mysql-community-client
  else
    sudo yum install -y mysql
  fi
fi

# -------- User Input --------
read -p "DB endpoint (localhost / RDS endpoint): " HOST
read -p "Database name: " DB
read -p "MySQL user: " USER
read -s -p "MySQL password: " PASS
echo
read -p "Department: " DEPT
read -p "Salary: " SAL
read -p "5 employee names (space separated): " E1 E2 E3 E4 E5

# -------- MySQL Commands --------
mysql -h "$HOST" -u "$USER" -p"$PASS" <<EOF
CREATE DATABASE IF NOT EXISTS $DB;
USE $DB;

CREATE TABLE IF NOT EXISTS employee (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  department VARCHAR(50),
  salary INT
);

INSERT INTO employee (name, department, salary) VALUES
('$E1','$DEPT',$SAL),
('$E2','$DEPT',$SAL),
('$E3','$DEPT',$SAL),
('$E4','$DEPT',$SAL),
('$E5','$DEPT',$SAL);
EOF

echo "✅ Employee setup completed successfully"
