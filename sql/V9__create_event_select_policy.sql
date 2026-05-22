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