
--     #=========================================================#
--     @  PROJETO FINAL DA DISCIPLINA DE BANCO DE DADOS I        @
--     @  SISTEMA DE BANCO DE DADOS: LOJA DE VIDEOGAMES          @
--     @  DOCENTE: MATEUS COSTA SANCHES                          @
--     @  PRONTUÁRIO: BI3032558                                  @
--     #=========================================================#
--     @  02_alteracoes.sql - EVOLUÇÃO ESTRUTURAL DO BANCO       @
--     #=========================================================#

    -- #=========================================================#

    -- #region ALTERAÇÃO NAS COLUNAS DO BANCO DE DADOS
        ALTER TABLE usuario
                        ADD CONSTRAINT check_privacidade_perfil CHECK (privacidade_perfil IN ('público', 'privado')),
                          ADD CONSTRAINT check_status_perfil CHECK (status_perfil IN ('ativo', 'inativo', 'banido')),
                                                  ADD CONSTRAINT check_saldo_carteira CHECK (saldo_carteira >= 0.00);

    -- #=========================================================#

        ALTER TABLE jogo        
                        ADD COLUMN classificacao_etaria VARCHAR(15) NOT NULL DEFAULT 'livre',
                                  ADD CONSTRAINT check_preco_jogo CHECK (preco_jogo >= 0.00),
                                                   ALTER COLUMN descricao TYPE VARCHAR(1000);

    -- #=========================================================#

        ALTER TABLE item_compra 
                        ADD CONSTRAINT check_status_item CHECK (status_item IN ('ativo', 'cancelado', 'reembolsado')),
                                   ADD CONSTRAINT check_desconto CHECK (desconto >= 0 AND desconto <= preco_unitario);
                            
    -- #=========================================================#

        ALTER TABLE pagamento   
                        ADD CONSTRAINT check_metodo_pagamento CHECK (metodo_pagamento IN ('cartao_debito', 'cartao_credito', 'pix', 'saldo_carteira', 'boleto')),
                                             ADD CONSTRAINT check_status_pagamento CHECK (status_pagamento IN ('pendente', 'aprovado', 'recusado', 'estornado'));

    -- #=========================================================#
    
        ALTER TABLE biblioteca
                        ADD COLUMN avaliacao_nota              INTEGER,
                        ADD COLUMN avaliacao_comentario  VARCHAR(1000),
                        ADD COLUMN data_avaliacao            TIMESTAMP,
                        ADD CONSTRAINT check_avaliacao_nota CHECK (avaliacao_nota BETWEEN 1 AND 5),
                        ADD CONSTRAINT check_avaliacao_consistente CHECK ((avaliacao_nota IS NULL AND avaliacao_comentario IS NULL AND data_avaliacao IS NULL)
                                                                                                OR (avaliacao_nota IS NOT NULL AND data_avaliacao IS NOT NULL));

    -- #=========================================================#

        ALTER TABLE sessao_jogo 
                        ADD CONSTRAINT check_sessao_datas CHECK (data_fim IS NULL OR data_fim >= data_inicio),
                                            ADD CONSTRAINT check_duracao_minutos CHECK (duracao_minutos >= 0);
    -- #endregion

    -- #=========================================================#