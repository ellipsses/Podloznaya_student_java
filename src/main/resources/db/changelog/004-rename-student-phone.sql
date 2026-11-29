--liquibase formatted sql

--changeset student:004-rename-student-phone dbms:postgresql
ALTER TABLE students RENAME COLUMN phone_number TO phone;

--rollback ALTER TABLE students RENAME COLUMN phone TO phone_number;
