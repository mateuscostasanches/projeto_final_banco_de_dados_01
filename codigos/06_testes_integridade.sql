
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
            VALUES (1, 'valtemir_varges', 'valval@exemplo.com', 'senha123', 'China', 0.00, 'ativo', 'publico', '1985-03-20', '2026-12-01');

            -- Resposta:
                -- ERRO:  duplicar valor da chave viola a restrição de unicidade "usuario_pkey"
                -- DETALHE:  Chave (id_usuario)=(1) já existe.
                
                -- USUÁRIO QUE JA EXISTE NO BANCO:

                    SELECT * FROM usuario WHERE id_usuario=1;

                    --   id_usuario | nome_usuario |      email_usuario      | senha_usuario |  pais  | saldo_carteira | status_perfil | privacidade_perfil | data_nascimento | data_cadastro
                    -- ------------+--------------+-------------------------+---------------+--------+----------------+---------------+--------------------+-----------------+---------------
                    --           1 | lucas_silva  | lucas.silva@exemplo.com | hash_usr_001  | Brasil |         150.00 | ativo         | publico            | 1999-04-12      | 2025-05-01
                    -- (1 linha)
        -- #endregion

    -- #=========================================================#

        -- #region TESTE 2
            -- Teste 2: verificação de referência a registro inexistente.
            -- não existe usuario com id_usuario - 9999.

            INSERT INTO compra (id_usuario, valor_total, status_compra, data_compra)
            VALUES (9999, 100.00, 'concluida', '2026-12-01 10:00:00');

            -- Resposta:
                -- ERRO:  inserção ou atualização em tabela "compra" viola restrição de chave estrangeira "compra_id_usuario_fkey"
                -- DETALHE:  Chave (id_usuario)=(9999) não está presente na tabela "usuario".

                -- USUÁRIO QUE NÃO EXISTE NO BANCO:

                    projeto_final_bd01=# SELECT * FROM usuario WHERE id_usuario=9999;

                    --   id_usuario | nome_usuario |      email_usuario      | senha_usuario |  pais  | saldo_carteira | status_perfil | privacidade_perfil | data_nascimento | data_cadastro
                    -- ------------+--------------+-------------------------+---------------+--------+----------------+---------------+--------------------+-----------------+---------------
                    -- (0 linhas)
        -- #endregion

    -- #=========================================================#

        -- #region TESTE 3
            -- Teste 3: verificação de ausência de valor obrigatório.
            -- metodo_pagamento não pode ser nulo.

            INSERT INTO pagamento (id_compra, metodo_pagamento, valor_pago, status_pagamento, data_pagamento)
            VALUES (1, NULL, 149.90, 'aprovado', '2026-06-01 14:21:00');

            -- Resultado: 
                -- ERRO:  o valor nulo na coluna "metodo_pagamento" da relação "pagamento" viola a restrição de não-nulo
                -- DETALHE:  Registro que falhou contém (34, 1, null, 149.90, aprovado, 2026-06-01 14:21:00).

                -- CHECK CONSTRAINT DE PAGAMENTO:
                \d pagamento
                -- "check_metodo_pagamento" CHECK (metodo_pagamento::text = ANY (ARRAY['cartao_debito'::character varying, 
                                                                                    -- 'cartao_credito'::character varying, 
                                                                                    -- 'pix'::character varying, 
                                                                                    -- 'saldo_carteira'::character varying, 
                                                                                    -- 'boleto'::character varying]::text[]))
        --#endregion

    -- #=========================================================#

        -- #region TESTE 4
            -- Teste 4: verificação de violação de check.
            -- avaliacao_nota deve estar entre os valores 1 e 5.

            INSERT INTO biblioteca (id_usuario, id_jogo, data_aquisicao, tempo_total_minutos, status_item, avaliacao_nota, avaliacao_comentario, data_avaliacao)
            VALUES (1, 21, '2026-12-01 10:00:00', 30, 'ativa', 6, 'Nota fora do intervalo.', '2026-12-02 10:00:00');

            -- Resultado:
                -- ERRO:  a nova linha da relação "biblioteca" viola a restrição de verificação "check_avaliacao_nota"
                -- DETALHE:  Registro que falhou contém (45, 1, 21, 2026-12-01, 30, ativa, 6, Nota fora do intervalo., 2026-12-02 10:00:00).

                -- CHECK CONSTRAINT DE BIBLIOTECA:
                \d biblioteca
                --  "check_avaliacao_nota" CHECK (avaliacao_nota >= 1 AND avaliacao_nota <= 5)
        -- #endregion 
    -- #endregion 

    -- #=========================================================#