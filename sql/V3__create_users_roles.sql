CREATE TABLE usuarios_roles(
    usuario_id INT NOT NULL,
    role_id INT NOT NULL,

    PRIMARY KEY(usuario_id, role_id),

    CONSTRAINT fk_usuario
        FOREIGN KEY(usuario_id)
        REFERENCES usuarios(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_role
        FOREIGN KEY(role_id)
        REFERENCES roles(id)
        ON DELETE CASCADE
);