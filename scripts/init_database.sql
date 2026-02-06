-- Terminate existing connections
DO
$$
BEGIN
    IF EXISTS (
        SELECT 1
        FROM pg_database
        WHERE datname = 'DataWarehouse'
    ) THEN
        PERFORM pg_terminate_backend(pid)
        FROM pg_stat_activity
        WHERE datname = 'DataWarehouse'
          AND pid <> pg_backend_pid();
    END IF;
END
$$;

-- Drop database if exists
DROP DATABASE IF EXISTS "DataWarehouse";

-- Create database
CREATE DATABASE "DataWarehouse"
    WITH
    OWNER = postgres
    ENCODING = 'UTF8'
    LC_COLLATE = 'en_US.UTF-8'
    LC_CTYPE = 'en_US.UTF-8'
    TABLESPACE = pg_default
    CONNECTION LIMIT = -1;

-- Connect to the database (psql only)
\connect "DataWarehouse";

-- Create schemas
CREATE SCHEMA IF NOT EXISTS bronze AUTHORIZATION postgres;
CREATE SCHEMA IF NOT EXISTS silver AUTHORIZATION postgres;
CREATE SCHEMA IF NOT EXISTS gold   AUTHORIZATION postgres;
