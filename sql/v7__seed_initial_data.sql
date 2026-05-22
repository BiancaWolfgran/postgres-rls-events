INSERT INTO roles (nome)
VALUES
('admin'),
('organizador'),
('participante');


INSERT INTO usuarios (nome, email, orgao)
VALUES
('Maria', 'maria@email.com', 'ABC'),
('João', 'joao@email.com', 'DEF'),
('José', 'jose@email.com', 'GHI');


INSERT INTO usuarios_roles (usuario_id, role_id)
VALUES
(1,1),
(1,2),
(2,3),
(3,3);


INSERT INTO eventos (titulo, data_evento, organizador_id)
VALUES
(
    'Workshop PostgreSQL',
    '2026-05-25',
    1
);


INSERT INTO inscricoes (usuario_id, evento_id)
VALUES
(1,1),
(2,1),
(3,1);