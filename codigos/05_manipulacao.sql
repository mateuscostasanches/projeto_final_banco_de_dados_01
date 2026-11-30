
--     #=========================================================#
--     @  PROJETO FINAL DA DISCIPLINA DE BANCO DE DADOS I        @
--     @  SISTEMA DE BANCO DE DADOS: LOJA DE VIDEOGAMES          @
--     @  DISCENTE: MATEUS COSTA SANCHES                         @
--     @  PRONTUÁRIO: BI3032558                                  @
--     #-========================================================#
--     @  05_manipulacao.sql - UPDATES E DELETES NO BANCO        @
--     #-========================================================#

    -- #=========================================================#

    -- #region UPDATES
        -- #region UPDATE 1
            SELECT id_jogo, nome_jogo, preco_jogo FROM jogo WHERE nome_jogo = 'Jardim das Marés';
            UPDATE jogo SET preco_jogo = 49.90 WHERE nome_jogo = 'Jardim das Marés';
            SELECT id_jogo, nome_jogo, preco_jogo FROM jogo WHERE nome_jogo = 'Jardim das Marés';
        -- #endregion

    -- #=========================================================#

        -- #region UPDATE 2
            SELECT id_usuario, nome_usuario, pais, status_perfil, privacidade_perfil FROM usuario WHERE pais = 'Portugal' AND status_perfil = 'ativo';
            UPDATE usuario SET privacidade_perfil = 'privado' WHERE pais = 'Portugal' AND status_perfil = 'ativo';
            SELECT id_usuario, nome_usuario, pais, status_perfil, privacidade_perfil FROM usuario WHERE pais = 'Portugal' AND status_perfil = 'ativo';
        -- #endregion

    -- #=========================================================#

        -- #region UPDATE 3
            SELECT id_usuario, nome_usuario, saldo_carteira FROM usuario WHERE status_perfil = 'ativo' AND saldo_carteira >= 100;
            UPDATE usuario SET saldo_carteira = ROUND((saldo_carteira * 1.10), 2) WHERE status_perfil = 'ativo' AND saldo_carteira >= 100;
            SELECT id_usuario, nome_usuario, saldo_carteira FROM usuario WHERE status_perfil = 'ativo' AND saldo_carteira >= 100;
        -- #endregion
    -- #endregion

    -- #=========================================================# 

    -- #region DELETES
        -- #region DELETE 1
            SELECT id_sessao, id_biblioteca, data_inicio, data_fim, duracao_minutos FROM sessao_jogo WHERE data_fim IS NULL AND data_inicio < '2026-11-01 00:00:00';
            DELETE FROM sessao_jogo WHERE data_fim IS NULL AND data_inicio < '2026-11-01 00:00:00';
            SELECT id_sessao, id_biblioteca, data_inicio, data_fim, duracao_minutos FROM sessao_jogo WHERE data_fim IS NULL AND data_inicio < '2026-11-01 00:00:00';
        -- #endregion

    -- #=========================================================# 

        -- #region DELETE 2
            SELECT id_jogo, id_genero FROM jogo_genero WHERE id_jogo = 17 AND id_genero = 13;
            DELETE FROM jogo_genero WHERE id_jogo = 17 AND id_genero = 13;
            SELECT id_jogo, id_genero FROM jogo_genero WHERE id_jogo = 17 AND id_genero = 13;
        -- #endregion

    -- #=========================================================# 

        -- #region DELETE 3
            SELECT 'compra' AS tabela, COUNT(*) AS qtd FROM compra WHERE id_compra = 30
            UNION ALL SELECT 'item_compra', COUNT(*) FROM item_compra WHERE id_compra = 30
            UNION ALL SELECT 'pagamento', COUNT(*) FROM pagamento WHERE id_compra = 30;

            DELETE FROM pagamento WHERE id_compra = 30;
            DELETE FROM item_compra WHERE id_compra = 30;
            DELETE FROM compra WHERE id_compra = 30 AND status_compra = 'pendente';

            SELECT 'compra' AS tabela, COUNT(*) AS qtd FROM compra WHERE id_compra = 30
            UNION ALL SELECT 'item_compra', COUNT(*) FROM item_compra WHERE id_compra = 30
            UNION ALL SELECT 'pagamento', COUNT(*) FROM pagamento WHERE id_compra = 30;
        -- #endregion
    -- #endregion

    -- #=========================================================#
