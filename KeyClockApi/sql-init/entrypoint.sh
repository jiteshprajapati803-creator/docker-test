#!/bin/bash
set -e

# Start SQL Server in background
/opt/mssql/bin/sqlservr &

# Wait for SQL Server to fully start
sleep 45

# Create the keycloak database (try both possible sqlcmd paths)
/opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P "$MSSQL_SA_PASSWORD" -d master -i /init.sql -C 2>/dev/null || \
/opt/mssql-tools/bin/sqlcmd -S localhost -U sa -P "$MSSQL_SA_PASSWORD" -d master -i /init.sql 2>/dev/null || \
echo "Database may already exist or sqlcmd not found, continuing..."

# Keep SQL Server running
wait
