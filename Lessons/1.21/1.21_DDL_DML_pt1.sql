-- .read Lessons/1.21/1.21_DDL_DML_pt1.sql

USE data_jobs;

DETACH DATABASE IF EXISTS jobs_mart;

--CREATE DATABASE IF NOT EXISTS jobs_mart; -- Does not work for me since I am working on local PC, instead using:
ATTACH IF NOT EXISTS 'C:/Users/jeffrey.hannaford/Downloads/DuckDB/jobs_mart.duckdb' AS jobs_mart;

SHOW DATABASES;

SELECT
    *
FROM
    information_schema.schemata;

USE jobs_mart;

DROP TABLE IF EXISTS staging.priority_roles;
DROP TABLE IF EXISTS staging.preferred_roles;

CREATE SCHEMA IF NOT EXISTS staging;

--DROP SCHEMA IF EXISTS staging;

CREATE TABLE IF NOT EXISTS staging.preferred_roles(
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR
);

SELECT *
FROM
    information_schema.tables;

TRUNCATE TABLE staging.preferred_roles;

--DROP TABLE IF EXISTS staging.preferred_roles;

INSERT INTO staging.preferred_roles (role_id, role_name)
VALUES
    (1,'Data Engineer'),
    (2, 'Senior Data Engineer'),
    (3,'Software Engineer');

SELECT
    *
FROM staging.preferred_roles;

ALTER TABLE staging.preferred_roles
ADD COLUMN preferred_role BOOLEAN;

--ALTER TABLE staging.preferred_roles
--DROP COLUMN preferred_role;

UPDATE staging.preferred_roles
SET preferred_role = TRUE 
WHERE role_id IN (1,2);

UPDATE staging.preferred_roles
SET preferred_role = FALSE 
WHERE role_id IN (3);

ALTER TABLE staging.preferred_roles
RENAME TO priority_roles;

ALTER TABLE staging.priority_roles
RENAME COLUMN preferred_role TO priority_lvl;

ALTER TABLE staging.priority_roles
ALTER COLUMN priority_lvl TYPE INTEGER;

UPDATE staging.priority_roles
SET priority_lvl = 3 
WHERE role_id IN (3);

SELECT
    *
FROM staging.priority_roles;
