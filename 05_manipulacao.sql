
--     #=========================================================#
--     @  PROJETO FINAL DA DISCIPLINA DE BANCO DE DADOS I        @
--     @  SISTEMA DE BANCO DE DADOS: LOJA DE VIDEOGAMES          @
--     @  DOCENTE: MATEUS COSTA SANCHES                          @
--     @  PRONTUÁRIO: BI3032558                                  @
--     #-========================================================#
--     @  05_manipulacao.sql - UPDATES E DELETES NO BANCO        @
--     #-========================================================#

    -- #=========================================================#

    -- #region UPDATES
        -- #region UPDATE 1
            SELECT id_jogo, nome_jogo, preco_jogo FROM jogo WHERE nome_jogo = 'Jardim das Marés';

            -- Consulta de Verificação ANTES do UPDATE:
                --  id_jogo |    nome_jogo     | preco_jogo
                -- ---------+------------------+------------
                --       12 | Jardim das Marés |      59.90
                -- (1 linha)

            UPDATE jogo SET preco_jogo = 49.90 WHERE nome_jogo = 'Jardim das Marés';
            SELECT id_jogo, nome_jogo, preco_jogo FROM jogo WHERE nome_jogo = 'Jardim das Marés';

            -- Consulta de Verificação DEPOIS do UPDATE:
                --  id_jogo |    nome_jogo     | preco_jogo
                -- ---------+------------------+------------
                --       12 | Jardim das Marés |      49.90
                -- (1 linha)
        -- #endregion

    -- #=========================================================#

        -- #region UPDATE 2
            SELECT id_usuario, nome_usuario, pais, status_perfil, privacidade_perfil FROM usuario WHERE pais = 'Portugal' AND status_perfil = 'ativo';

            -- Consulta de Verificação ANTES do UPDATE:
                --  id_usuario |  nome_usuario   |   pais   | status_perfil | privacidade_perfil
                -- ------------+-----------------+----------+---------------+--------------------
                --           3 | rafael_costa    | Portugal | ativo         | público
                --           9 | marina_ferreira | Portugal | ativo         | público
                --          14 | bruno_teixeira  | Portugal | ativo         | público
                -- (3 linhas)

            UPDATE usuario SET privacidade_perfil = 'privado' WHERE pais = 'Portugal' AND status_perfil = 'ativo';
            SELECT id_usuario, nome_usuario, pais, status_perfil, privacidade_perfil FROM usuario WHERE pais = 'Portugal' AND status_perfil = 'ativo';

            -- Consulta de Verificação DEPOIS do UPDATE:
                --  id_usuario |  nome_usuario   |   pais   | status_perfil | privacidade_perfil
                -- ------------+-----------------+----------+---------------+--------------------
                --           3 | rafael_costa    | Portugal | ativo         | privado
                --           9 | marina_ferreira | Portugal | ativo         | privado
                --          14 | bruno_teixeira  | Portugal | ativo         | privado
                -- (3 linhas)
        -- #endregion

    -- #=========================================================#

        -- #region UPDATE 3
            SELECT id_usuario, nome_usuario, saldo_carteira FROM usuario WHERE status_perfil = 'ativo' AND saldo_carteira >= 100;

            -- Consulta de Verificação ANTES do UPDATE:
                --  id_usuario |  nome_usuario   | saldo_carteira
                -- ------------+-----------------+----------------
                --           1 | lucas_silva     |         150.00
                --           7 | julia_martins   |         220.00
                --          13 | larissa_matos   |         510.00
                --           9 | marina_ferreira |         300.00
                -- (4 linhas)

            UPDATE usuario SET saldo_carteira = ROUND((saldo_carteira * 1.10), 2) WHERE status_perfil = 'ativo' AND saldo_carteira >= 100;
            SELECT id_usuario, nome_usuario, saldo_carteira FROM usuario WHERE status_perfil = 'ativo' AND saldo_carteira >= 100;

            -- Consulta de Verificação DEPOIS do UPDATE:
                --  id_usuario |  nome_usuario   | saldo_carteira
                -- ------------+-----------------+----------------
                --           1 | lucas_silva     |         165.00
                --           7 | julia_martins   |         242.00
                --          13 | larissa_matos   |         561.00
                --           9 | marina_ferreira |         330.00
                -- (4 linhas)

        -- #endregion
    -- #endregion

    -- #=========================================================# 

    -- #region DELETES

        -- #region DELETE 1
            SELECT id_sessao, id_biblioteca, data_inicio, data_fim, duracao_minutos FROM sessao_jogo WHERE data_fim IS NULL AND data_inicio < '2026-11-01 00:00:00';

            -- Consulta de Verificação ANTES do DELETE:
                --  id_sessao | id_biblioteca |     data_inicio     | data_fim | duracao_minutos
                -- -----------+---------------+---------------------+----------+-----------------
                --         10 |             3 | 2026-08-10 15:00:00 |          |
                --         20 |             3 | 2026-08-10 15:00:00 |          |
                -- (2 linhas)

            DELETE FROM sessao_jogo WHERE data_fim IS NULL AND data_inicio < '2026-11-01 00:00:00';
            SELECT id_sessao, id_biblioteca, data_inicio, data_fim, duracao_minutos FROM sessao_jogo WHERE data_fim IS NULL AND data_inicio < '2026-11-01 00:00:00';

            -- Consulta de Verificação DEPOIS do DELETE:
                --  id_sessao | id_biblioteca | data_inicio | data_fim | duracao_minutos
                -- -----------+---------------+-------------+----------+-----------------
                -- (0 linha)

        -- #endregion

    -- #=========================================================# 

        -- #region DELETE 2
            SELECT id_jogo, id_genero FROM jogo_genero WHERE id_jogo = 17 AND id_genero = 13;

            -- Consulta de Verificação ANTES do DELETE:
                --  id_jogo | id_genero
                -- ---------+-----------
                --       17 |        13
                -- (1 linha)

            DELETE FROM jogo_genero WHERE id_jogo = 17 AND id_genero = 13;
            SELECT id_jogo, id_genero FROM jogo_genero WHERE id_jogo = 17 AND id_genero = 13;

            -- Consulta de Verificação DEPOIS do DELETE:
                --  id_jogo | id_genero
                -- ---------+-----------
                -- (0 linha)

        -- #endregion

    -- #=========================================================# 

        -- #region DELETE 3
            SELECT 'compra' AS tabela, COUNT(*) AS qtd FROM compra WHERE id_compra = 30
            UNION ALL SELECT 'item_compra', COUNT(*) FROM item_compra WHERE id_compra = 30
            UNION ALL SELECT 'pagamento', COUNT(*) FROM pagamento WHERE id_compra = 30;

            -- Consulta de Verificação ANTES do DELETE:
                --    tabela    | qtd
                -- -------------+-----
                --  compra      |   1
                --  item_compra |   1
                --  pagamento   |   1
                -- (3 linhas)

            DELETE FROM pagamento WHERE id_compra = 30;
            DELETE FROM item_compra WHERE id_compra = 30;
            DELETE FROM compra WHERE id_compra = 30 AND status_compra = 'pendente';

            SELECT 'compra' AS tabela, COUNT(*) AS qtd FROM compra WHERE id_compra = 30
            UNION ALL SELECT 'item_compra', COUNT(*) FROM item_compra WHERE id_compra = 30
            UNION ALL SELECT 'pagamento', COUNT(*) FROM pagamento WHERE id_compra = 30;

            -- Consulta de Verificação DEPOIS do DELETE:
                --    tabela    | qtd
                -- -------------+-----
                --  compra      |   0
                --  item_compra |   0
                --  pagamento   |   0
                -- (3 linhas)

        -- #endregion
    -- #endregion

    -- #=========================================================#