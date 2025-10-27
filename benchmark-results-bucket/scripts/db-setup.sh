#!/bin/bash
# db-setup.sh — setup PostgreSQL for Sysbench benchmark

sudo apt update -y
sudo apt install -y postgresql postgresql-contrib

# Allow remote connections
sudo sed -i "s/#listen_addresses = 'localhost'/listen_addresses = '*'/g" /etc/postgresql/*/main/postgresql.conf
echo "host all all 0.0.0.0/0 md5" | sudo tee -a /etc/postgresql/*/main/pg_hba.conf

# Restart PostgreSQL
sudo systemctl restart postgresql

# Setup database and user
sudo -u postgres psql -c "CREATE DATABASE sysbench_db;"
sudo -u postgres psql -c "CREATE USER sysbench WITH PASSWORD 'password';"
sudo -u postgres psql -c "GRANT ALL PRIVILEGES ON DATABASE sysbench_db TO sysbench;"

echo "✅ PostgreSQL setup completed on DB instance."
