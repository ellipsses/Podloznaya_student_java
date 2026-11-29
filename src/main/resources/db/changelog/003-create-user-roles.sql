--liquibase formatted sql

--changeset student:003-create-user-roles dbms:postgresql
CREATE TABLE IF NOT EXISTS user_roles (
    user_id BIGINT NOT NULL,
    role VARCHAR(255) CHECK (role IN ('ADMIN', 'STUDENT')),
    CONSTRAINT fk_user_roles_user FOREIGN KEY (user_id) REFERENCES users (id)
);
