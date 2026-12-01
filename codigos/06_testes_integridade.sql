
--     #=========================================================#
--     @  PROJETO FINAL DA DISCIPLINA DE BANCO DE DADOS I        @
--     @  SISTEMA DE BANCO DE DADOS: LOJA DE VIDEOGAMES          @
--     @  DISCENTE: MATEUS COSTA SANCHES                         @
--     @  PRONTUÁRIO: BI3032558                                  @
--     #-========================================================#
--     @  06_testes_integridade.sql - INTEGRIDADE DO BANCO       @
--     #-========================================================#

    -- #=========================================================#

    -- #region TESTES INTEGRIDADE
        -- #region TESTE 1
            -- Teste 1: verificação de duplicidade de chave primária.
            -- já existe usuário com id_usuario = 1.
            
            INSERT INTO usuario (id_usuario, nome_usuario, email_usuario, senha_usuario, pais, saldo_carteira, status_perfil, privacidade_perfil, data_nascimento, data_cadastro) 
            VALUES (1, 'valtemir_varges', 'valval@exemplo.com', 'senha123', 'China', 0.00, 'ativo', 'público', '1985-03-20', '2026-12-01');
        -- #endregion

    -- #=========================================================#

        -- #region TESTE 2
            -- Teste 2: verificação de referência a registro inexistente.
            -- não existe usuario com id_usuario - 9999.

            INSERT INTO compra (id_usuario, valor_total, status_compra, data_compra)
            VALUES (9999, 100.00, 'concluida', '2026-12-01 10:00:00');
        -- #endregion

    -- #=========================================================#

        -- #region TESTE 3
            -- Teste 3: verificação de ausência de valor obrigatório.
            -- metodo_pagamento não pode ser nulo.

            INSERT INTO pagamento (id_compra, metodo_pagamento, valor_pago, status_pagamento, data_pagamento)
            VALUES (1, NULL, 149.90, 'aprovado', '2026-06-01 14:21:00');
        --#endregion

    -- #=========================================================#

        -- #region TESTE 4
            -- Teste 4: verificação de violação de check.
            -- avaliacao_nota deve estar entre os valores 1 e 5.

            INSERT INTO biblioteca (id_usuario, id_jogo, data_aquisicao, tempo_total_minutos, status_item, avaliacao_nota, avaliacao_comentario, data_avaliacao)
            VALUES (1, 21, '2026-12-01 10:00:00', 30, 'ativa', 6, 'Nota fora do intervalo.', '2026-12-02 10:00:00');
        -- #endregion 
    -- #endregion 

    -- #=========================================================#