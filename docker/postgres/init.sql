-- Create DHIS2 user
CREATE USER dhis WITH PASSWORD 'dhis_dev_pass';

-- Create DHIS2 database
CREATE DATABASE dhis2 OWNER dhis;

-- Grant privileges on dhis2 database
GRANT ALL PRIVILEGES ON DATABASE dhis2 TO dhis;

-- Switch to dhis2 database so PostGIS is created in the correct DB
\c dhis2

-- Create PostGIS extension in dhis2 database
CREATE EXTENSION IF NOT EXISTS postgis SCHEMA public;

-- Grant privileges to dhis user
GRANT ALL ON SCHEMA public TO dhis;
GRANT ALL ON ALL TABLES IN SCHEMA public TO dhis;
GRANT ALL ON ALL SEQUENCES IN SCHEMA public TO dhis;
GRANT ALL ON ALL FUNCTIONS IN SCHEMA public TO dhis;