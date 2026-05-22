CREATE TABLE eventos(
    id SERIAL PRIMARY KEY,
    titulo VARCHAR(255),
    descricao TEXT,
    data_evento TIMESTAMPTZ,
    organizador_id INT NOT NULL,
    criado_em TIMESTAMPTZ DEFAULT NOW(),

    CONSTRAINT fk_evento_organizador
        FOREIGN KEY(organizador_id)
        REFERENCES usuarios(id)

);