CREATE TABLE inscricoes (
    usuario_id INT NOT NULL,
    evento_id INT NOT NULL,

    data_inscricao TIMESTAMPTZ DEFAULT NOW(),

    PRIMARY KEY (usuario_id, evento_id),

    CONSTRAINT fk_inscricao_usuario
        FOREIGN KEY(usuario_id)
        REFERENCES usuarios(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_inscricao_evento
        FOREIGN KEY(evento_id)
        REFERENCES eventos(id)
        ON DELETE CASCADE
);

