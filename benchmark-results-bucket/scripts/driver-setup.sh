#!/bin/bash
# driver-setup.sh — setup Sysbench benchmark client

sudo apt update -y
sudo apt install -y sysbench postgresql-client

# Verify installation
sysbench --version
psql --version

echo " Sysbench driver setup completed. Ready to run benchmarks."
