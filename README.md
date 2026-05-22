
# postgres-rls-events

Projeto de estudo em PostgreSQL utilizando Flyway para versionamento de banco de dados e implementação de Row Level Security (RLS).

O objetivo deste laboratório é simular um ambiente corporativo real com:

* modelagem relacional
* controle de acesso baseado em roles
* migrations versionadas
* integridade referencial
* políticas de segurança em nível de linha (RLS)
* ambiente reproduzível

---

# Tecnologias

* PostgreSQL
* Flyway
* DBeaver
* Git

---

# Objetivos do projeto

Este projeto foi criado para praticar:

* versionamento de schema com Flyway
* evolução incremental de banco de dados
* modelagem relacional
* relacionamentos N:N
* criação de constraints
* uso de foreign keys
* controle de acesso com RLS
* separação entre usuários, roles e permissões
* arquitetura de banco voltada para sistemas multiusuário

---

# Estrutura do projeto

```text
postgres-rls-events/
│
├── sql/
│   ├── V1__create_users.sql
│   ├── V2__create_roles.sql
│   ├── V3__create_users_roles.sql
│   ├── V4__add_unique_to_users_email.sql
│   ├── V5__create_events.sql
│   ├── V6__create_inscriptions.sql
│   ├── V7__seed_initial_data.sql
│   ├── V8__enable_rls.sql
│   └── V9__create_event_select_policy.sql
│
├── flyway.conf.example
├── .gitignore
└── README.md
```

---

# Modelo relacional

```mermaid
erDiagram

    usuarios ||--o{ usuarios_roles : possui
    roles ||--o{ usuarios_roles : pertence

    usuarios ||--o{ eventos : organiza

    usuarios ||--o{ inscricoes : participa
    eventos ||--o{ inscricoes : possui

    usuarios {
        int id
        string nome
        string email
        string orgao
    }

    roles {
        int id
        string nome
    }

    usuarios_roles {
        int usuario_id
        int role_id
    }

    eventos {
        int id
        string titulo
        string descricao
        timestamptz data_evento
        int organizador_id
    }

    inscricoes {
        int usuario_id
        int evento_id
        timestamptz data_inscricao
    }
```

---

# Migrations

## V1__create_users.sql

Criação da tabela de usuários.

---

## V2__create_roles.sql

Criação da tabela de roles do sistema.

Exemplos:

* admin
* organizador
* participante

---

## V3__create_users_roles.sql

Tabela intermediária responsável pela relação N:N entre usuários e roles.

---

## V4__add_unique_to_users_email.sql

Adição de constraint UNIQUE para garantir unicidade dos e-mails.

---

## V5__create_events.sql

Criação da tabela de eventos.

Cada evento possui um organizador vinculado à tabela usuarios.

---

## V6__create_inscriptions.sql

Tabela intermediária responsável pelas inscrições dos usuários nos eventos.

---

## V7__seed_initial_data.sql

Inserção de dados iniciais para testes.

---

## V8__enable_rls.sql

Ativação de Row Level Security na tabela eventos.

---

## V9__create_event_select_policy.sql

Criação da policy que restringe visualização de eventos.

Usuários podem visualizar:

* eventos organizados por eles
* eventos nos quais estão inscritos

---

# Row Level Security (RLS)

O projeto utiliza Row Level Security para restringir acesso aos dados com base no usuário atual da sessão.

Exemplo de política:

```sql
CREATE POLICY eventos_select_policy
ON eventos
FOR SELECT
USING (

    organizador_id =
    current_setting('app.user_id')::INT

    OR

    EXISTS (
        SELECT 1
        FROM inscricoes i
        WHERE i.evento_id = eventos.id
        AND i.usuario_id =
            current_setting('app.user_id')::INT
    )
);
```

---

# Como executar o projeto

## 1. Criar database

```sql
CREATE DATABASE evento_db;
```

---

## 2. Configurar Flyway

Criar arquivo:

```text
flyway.conf
```

Exemplo:

```properties
flyway.url=jdbc:postgresql://localhost:5432/evento_db
flyway.user=postgres
flyway.password=CHANGE_ME

flyway.locations=filesystem:sql
```

---

## 3. Executar migrations

```bash
flyway migrate
```

---

## 4. Verificar status

```bash
flyway info
```

---

# Testando o RLS

## Usuário 1

```sql
SET app.user_id = '1';

SELECT * FROM eventos;
```

---

## Usuário 2

```sql
SET app.user_id = '2';

SELECT * FROM eventos;
```

Cada usuário visualizará apenas os eventos permitidos pela policy.

---

# Exemplos de consultas

## Usuários, eventos e roles

```sql
SELECT
    u.nome AS usuario,
    e.titulo AS evento,
    r.nome AS role
FROM usuarios_roles ur
JOIN usuarios u
    ON u.id = ur.usuario_id
JOIN roles r
    ON r.id = ur.role_id
JOIN inscricoes i
    ON i.usuario_id = u.id
JOIN eventos e
    ON e.id = i.evento_id;
```

---

# Aprendizados

Durante o desenvolvimento deste laboratório foram praticados:

* Flyway migrations
* PostgreSQL RLS
* modelagem relacional
* joins múltiplos
* foreign keys
* constraints
* chaves compostas
* tabelas intermediárias
* versionamento de schema
* integridade referencial
* segurança em banco de dados
* arquitetura multiusuário

---

# Melhorias futuras

Possíveis evoluções do projeto:

* tabela de permissions
* role_permissions
* auditoria com triggers
* soft delete
* logs de acesso
* índices para performance
* Docker Compose
* CI/CD com GitHub Actions
* integração com backend
* autenticação JWT

---

# Autor

Projeto desenvolvido como laboratório de estudos para especialização em PostgreSQL, administração de banco de dados e engenharia de dados.
