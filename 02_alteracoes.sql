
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
        -- #region USUARIO    
            ALTER TABLE usuario
                            ADD CONSTRAINT check_privacidade_perfil CHECK (privacidade_perfil IN ('público', 'privado')),
                              ADD CONSTRAINT check_status_perfil CHECK (status_perfil IN ('ativo', 'inativo', 'banido')),
                                                      ADD CONSTRAINT check_saldo_carteira CHECK (saldo_carteira >= 0.00);
            
            -- antes das alterações:
            --                                                 Tabela "public.usuario"
            --        Coluna       |          Tipo          | Ordenação | Pode ser nulo |                   Padrão
            -- --------------------+------------------------+-----------+---------------+---------------------------------------------
            --  id_usuario         | integer                |           | not null      | nextval('usuario_id_usuario_seq'::regclass)
            --  nome_usuario       | character varying(150) |           | not null      |
            --  email_usuario      | character varying(150) |           | not null      |
            --  senha_usuario      | character varying(255) |           | not null      |
            --  pais               | character varying(100) |           | not null      |
            --  saldo_carteira     | numeric(10,2)          |           | not null      | 0.00
            --  status_perfil      | character varying(20)  |           | not null      | 'ativo'::character varying
            --  privacidade_perfil | character varying(20)  |           | not null      | 'público'::character varying
            --  data_nascimento    | date                   |           | not null      |
            --  data_cadastro      | date                   |           | not null      | CURRENT_DATE
            -- índices:
            --     "usuario_pkey" PRIMARY KEY, btree (id_usuario)
            --     "usuario_email_usuario_key" UNIQUE CONSTRAINT, btree (email_usuario)
            --     "usuario_nome_usuario_key" UNIQUE CONSTRAINT, btree (nome_usuario)

            -- depois das alterações:
            --                                                 Tabela "public.usuario"
            --        Coluna       |          Tipo          | Ordenação | Pode ser nulo |                   Padrão
            -- --------------------+------------------------+-----------+---------------+---------------------------------------------
            --  id_usuario         | integer                |           | not null      | nextval('usuario_id_usuario_seq'::regclass)
            --  nome_usuario       | character varying(150) |           | not null      |
            --  email_usuario      | character varying(150) |           | not null      |
            --  senha_usuario      | character varying(255) |           | not null      |
            --  pais               | character varying(100) |           | not null      |
            --  saldo_carteira     | numeric(10,2)          |           | not null      | 0.00
            --  status_perfil      | character varying(20)  |           | not null      | 'ativo'::character varying
            --  privacidade_perfil | character varying(20)  |           | not null      | 'público'::character varying
            --  data_nascimento    | date                   |           | not null      |
            --  data_cadastro      | date                   |           | not null      | CURRENT_DATE
            -- ═ndices:
            --     "usuario_pkey" PRIMARY KEY, btree (id_usuario)
            --     "usuario_email_usuario_key" UNIQUE CONSTRAINT, btree (email_usuario)
            --     "usuario_nome_usuario_key" UNIQUE CONSTRAINT, btree (nome_usuario)
            -- Restrições de verificação:
            --     "check_privacidade_perfil" CHECK (privacidade_perfil::text = ANY (ARRAY['público'::character varying, 'privado'::character varying]::text[]))
            --     "check_saldo_carteira" CHECK (saldo_carteira >= 0.00)
            --     "check_status_perfil" CHECK (status_perfil::text = ANY (ARRAY['ativo'::character varying, 'inativo'::character varying, 'banido'::character varying]::text[]))
        -- #endregion

    -- #=========================================================#

        -- #region JOGO
            ALTER TABLE jogo        
                            ADD COLUMN classificacao_etaria VARCHAR(15) NOT NULL DEFAULT 'livre',
                                      ADD CONSTRAINT check_preco_jogo CHECK (preco_jogo >= 0.00),
                                                       ALTER COLUMN descricao TYPE VARCHAR(1000);

            -- antes das alterações:
                --                                                Tabela "public.jogo"
                --       Coluna      |          Tipo          | Ordenação | Pode ser nulo |                Padrão
                -- ------------------+------------------------+-----------+---------------+---------------------------------------
                --  id_jogo          | integer                |           | not null      | nextval('jogo_id_jogo_seq'::regclass)
                --  id_desenvolvedor | integer                |           | not null      |
                --  nome_jogo        | character varying(150) |           | not null      |
                --  descricao        | character varying(500) |           | not null      |
                --  data_lancamento  | date                   |           | not null      |
                --  preco_jogo       | numeric(10,2)          |           | not null      | 0.00
                -- índices:
                --     "jogo_pkey" PRIMARY KEY, btree (id_jogo)
                --     "jogo_nome_jogo_key" UNIQUE CONSTRAINT, btree (nome_jogo)
                -- Restrições de chave estrangeira:
                --     "jogo_id_desenvolvedor_fkey" FOREIGN KEY (id_desenvolvedor) REFERENCES desenvolvedor(id_desenvolvedor)
                -- Referenciada por:
                --     TABLE "biblioteca" CONSTRAINT "biblioteca_id_jogo_fkey" FOREIGN KEY (id_jogo) REFERENCES jogo(id_jogo)
                --     TABLE "item_compra" CONSTRAINT "item_compra_id_jogo_fkey" FOREIGN KEY (id_jogo) REFERENCES jogo(id_jogo)
                --     TABLE "jogo_genero" CONSTRAINT "jogo_genero_id_jogo_fkey" FOREIGN KEY (id_jogo) REFERENCES jogo(id_jogo) ON DELETE CASCADE

            -- depois das alterações:
            --                                                     Tabela "public.jogo"
            --         Coluna        |          Tipo           | Ordenação | Pode ser nulo |                Padrão
            -- ----------------------+-------------------------+-----------+---------------+---------------------------------------
            --  id_jogo              | integer                 |           | not null      | nextval('jogo_id_jogo_seq'::regclass)
            --  id_desenvolvedor     | integer                 |           | not null      |
            --  nome_jogo            | character varying(150)  |           | not null      |
            --  descricao            | character varying(1000) |           | not null      |
            --  data_lancamento      | date                    |           | not null      |
            --  preco_jogo           | numeric(10,2)           |           | not null      | 0.00
            --  classificacao_etaria | character varying(15)   |           | not null      | 'livre'::character varying
            -- índices:
            --     "jogo_pkey" PRIMARY KEY, btree (id_jogo)
            --     "jogo_nome_jogo_key" UNIQUE CONSTRAINT, btree (nome_jogo)
            -- Restrições de verificação:
            --     "check_preco_jogo" CHECK (preco_jogo >= 0.00)
            -- Restrições de chave estrangeira:
            --     "jogo_id_desenvolvedor_fkey" FOREIGN KEY (id_desenvolvedor) REFERENCES desenvolvedor(id_desenvolvedor)
            -- Referenciada por:
            --     TABLE "biblioteca" CONSTRAINT "biblioteca_id_jogo_fkey" FOREIGN KEY (id_jogo) REFERENCES jogo(id_jogo)
            --     TABLE "item_compra" CONSTRAINT "item_compra_id_jogo_fkey" FOREIGN KEY (id_jogo) REFERENCES jogo(id_jogo)
            --     TABLE "jogo_genero" CONSTRAINT "jogo_genero_id_jogo_fkey" FOREIGN KEY (id_jogo) REFERENCES jogo(id_jogo) ON DELETE CASCADE
        -- #endregion 
    
    -- #=========================================================#

        -- #region COMPRA
            ALTER TABLE compra 
                            ADD CONSTRAINT compra_id_usuario_fkey FOREIGN KEY (id_usuario) REFERENCES usuario (id_usuario);

            -- antes das alterações:
                --                                                Tabela "public.compra"
                --     Coluna     |            Tipo             | Ordenação | Pode ser nulo |                  Padrão
                -- ---------------+-----------------------------+-----------+---------------+-------------------------------------------
                --  id_compra     | integer                     |           | not null      | nextval('compra_id_compra_seq'::regclass)
                --  id_usuario    | integer                     |           | not null      |
                --  valor_total   | numeric(10,2)               |           | not null      | 0.00
                --  status_compra | character varying(20)       |           | not null      | 'pendente'::character varying
                --  data_compra   | timestamp without time zone |           | not null      | CURRENT_TIMESTAMP
                -- índices:
                --     "compra_pkey" PRIMARY KEY, btree (id_compra)
                -- Referenciada por:
                --     TABLE "item_compra" CONSTRAINT "item_compra_id_compra_fkey" FOREIGN KEY (id_compra) REFERENCES compra(id_compra) ON DELETE CASCADE
                --     TABLE "pagamento" CONSTRAINT "pagamento_id_compra_fkey" FOREIGN KEY (id_compra) REFERENCES compra(id_compra)

            -- depois das alterações:
                --                                                Tabela "public.compra"
                --     Coluna     |            Tipo             | Ordenação | Pode ser nulo |                  Padrão
                -- ---------------+-----------------------------+-----------+---------------+-------------------------------------------
                --  id_compra     | integer                     |           | not null      | nextval('compra_id_compra_seq'::regclass)
                --  id_usuario    | integer                     |           | not null      |
                --  valor_total   | numeric(10,2)               |           | not null      | 0.00
                --  status_compra | character varying(20)       |           | not null      | 'pendente'::character varying
                --  data_compra   | timestamp without time zone |           | not null      | CURRENT_TIMESTAMP
                -- índices:
                --     "compra_pkey" PRIMARY KEY, btree (id_compra)
                -- Restrições de chave estrangeira:
                --     "compra_id_usuario_fkey" FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario)
                -- Referenciada por:
                --     TABLE "item_compra" CONSTRAINT "item_compra_id_compra_fkey" FOREIGN KEY (id_compra) REFERENCES compra(id_compra) ON DELETE CASCADE
                --     TABLE "pagamento" CONSTRAINT "pagamento_id_compra_fkey" FOREIGN KEY (id_compra) REFERENCES compra(id_compra)
        -- #endregion

    -- #=========================================================#

        -- #region ITEM_COMPRA
            ALTER TABLE item_compra 
                            ADD CONSTRAINT check_status_item CHECK (status_item IN ('ativo', 'cancelado', 'reembolsado')),
                                       ADD CONSTRAINT check_desconto CHECK (desconto >= 0 AND desconto <= preco_unitario);
                
            -- antes das alterações:
                --                                           Tabela "public.item_compra"
                --      Coluna     |         Tipo          | Ordenação | Pode ser nulo |           Padrão
                -- ----------------+-----------------------+-----------+---------------+----------------------------
                --  id_compra      | integer               |           | not null      |
                --  id_jogo        | integer               |           | not null      |
                --  preco_unitario | numeric(10,2)         |           | not null      |
                --  desconto       | numeric(10,2)         |           | not null      | 0.00
                --  status_item    | character varying(20) |           | not null      | 'ativo'::character varying
                -- índices:
                --     "item_compra_pkey" PRIMARY KEY, btree (id_compra, id_jogo)
                -- Restrições de chave estrangeira:
                --     "item_compra_id_compra_fkey" FOREIGN KEY (id_compra) REFERENCES compra(id_compra) ON DELETE CASCADE
                --     "item_compra_id_jogo_fkey" FOREIGN KEY (id_jogo) REFERENCES jogo(id_jogo)

            -- depois das alterações:
                --                                           Tabela "public.item_compra"
                --      Coluna     |         Tipo          | Ordenação | Pode ser nulo |           Padrão
                -- ----------------+-----------------------+-----------+---------------+----------------------------
                --  id_compra      | integer               |           | not null      |
                --  id_jogo        | integer               |           | not null      |
                --  preco_unitario | numeric(10,2)         |           | not null      |
                --  desconto       | numeric(10,2)         |           | not null      | 0.00
                --  status_item    | character varying(20) |           | not null      | 'ativo'::character varying
                -- índices:
                --     "item_compra_pkey" PRIMARY KEY, btree (id_compra, id_jogo)
                -- Restrições de verificação:
                --     "check_desconto" CHECK (desconto >= 0::numeric AND desconto <= preco_unitario)
                --     "check_status_item" CHECK (status_item::text = ANY (ARRAY['ativo'::character varying, 'cancelado'::character varying, 'reembolsado'::character varying]::text[]))
                -- Restrições de chave estrangeira:
                --     "item_compra_id_compra_fkey" FOREIGN KEY (id_compra) REFERENCES compra(id_compra) ON DELETE CASCADE
                --     "item_compra_id_jogo_fkey" FOREIGN KEY (id_jogo) REFERENCES jogo(id_jogo)
        -- #endregion

    -- #=========================================================#

        -- #region PAGAMENTO
            ALTER TABLE pagamento   
                            ADD CONSTRAINT check_metodo_pagamento CHECK (metodo_pagamento IN ('cartao_debito', 'cartao_credito', 'pix', 'saldo_carteira', 'boleto')),
                                                 ADD CONSTRAINT check_status_pagamento CHECK (status_pagamento IN ('pendente', 'aprovado', 'recusado', 'estornado'));

            -- antes das alterações:
                --                                                   Tabela "public.pagamento"
                --       Coluna      |            Tipo             | Ordenação | Pode ser nulo |                     Padrão
                -- ------------------+-----------------------------+-----------+---------------+-------------------------------------------------
                --  id_pagamento     | integer                     |           | not null      | nextval('pagamento_id_pagamento_seq'::regclass)
                --  id_compra        | integer                     |           | not null      |
                --  metodo_pagamento | character varying(20)       |           | not null      |
                --  valor_pago       | numeric(10,2)               |           | not null      |
                --  status_pagamento | character varying(20)       |           | not null      | 'pendente'::character varying
                --  data_pagamento   | timestamp without time zone |           | not null      | CURRENT_TIMESTAMP
                -- índices:
                --     "pagamento_pkey" PRIMARY KEY, btree (id_pagamento)
                -- Restrições de chave estrangeira:
                --     "pagamento_id_compra_fkey" FOREIGN KEY (id_compra) REFERENCES compra(id_compra)

            -- depois das alterações:
                    --                                                   Tabela "public.pagamento"
                    --       Coluna      |            Tipo             | Ordenação | Pode ser nulo |                     Padrão
                    -- ------------------+-----------------------------+-----------+---------------+-------------------------------------------------
                    --  id_pagamento     | integer                     |           | not null      | nextval('pagamento_id_pagamento_seq'::regclass)
                    --  id_compra        | integer                     |           | not null      |
                    --  metodo_pagamento | character varying(20)       |           | not null      |
                    --  valor_pago       | numeric(10,2)               |           | not null      |
                    --  status_pagamento | character varying(20)       |           | not null      | 'pendente'::character varying
                    --  data_pagamento   | timestamp without time zone |           | not null      | CURRENT_TIMESTAMP
                    -- índices:
                    --     "pagamento_pkey" PRIMARY KEY, btree (id_pagamento)
                    -- Restrições de verificaþÒo:
                    --     "check_metodo_pagamento" CHECK (metodo_pagamento::text = ANY (ARRAY['cartao_debito'::character varying, 'cartao_credito'::character varying, 'pix'::character varying, 'saldo_carteira'::character varying, 'boleto'::character varying]::text[]))
                    --     "check_status_pagamento" CHECK (status_pagamento::text = ANY (ARRAY['pendente'::character varying, 'aprovado'::character varying, 'recusado'::character varying, 'estornado'::character varying]::text[]))
                    -- Restrições de chave estrangeira:
                    --     "pagamento_id_compra_fkey" FOREIGN KEY (id_compra) REFERENCES compra(id_compra)
        -- #endregion

    -- #=========================================================#
    
        -- #region BIBLIOTECA
            ALTER TABLE biblioteca
                            ADD COLUMN avaliacao_nota              INTEGER,
                            ADD COLUMN avaliacao_comentario  VARCHAR(1000),
                            ADD COLUMN data_avaliacao            TIMESTAMP,
                            ADD CONSTRAINT check_avaliacao_nota CHECK (avaliacao_nota BETWEEN 1 AND 5),
                            ADD CONSTRAINT biblioteca_id_usuario_fkey FOREIGN KEY (id_usuario) REFERENCES usuario (id_usuario), 
                            ADD CONSTRAINT check_avaliacao_consistente CHECK ((avaliacao_nota IS NULL AND avaliacao_comentario IS NULL AND data_avaliacao IS NULL)
                                                                                                    OR (avaliacao_nota IS NOT NULL AND data_avaliacao IS NOT NULL));

             -- antes das alterações:
                --                                                Tabela "public.biblioteca"
                --        Coluna        |         Tipo          | Ordenação | Pode ser nulo |                      Padrão
                -- ---------------------+-----------------------+-----------+---------------+---------------------------------------------------
                --  id_biblioteca       | integer               |           | not null      | nextval('biblioteca_id_biblioteca_seq'::regclass)
                --  id_usuario          | integer               |           | not null      |
                --  id_jogo             | integer               |           | not null      |
                --  data_aquisicao      | date                  |           | not null      | CURRENT_DATE
                --  tempo_total_minutos | integer               |           | not null      | 0
                --  status_item         | character varying(20) |           | not null      | 'ativo'::character varying
                -- índices:
                --     "biblioteca_pkey" PRIMARY KEY, btree (id_biblioteca)
                --     "biblioteca_id_usuario_id_jogo_key" UNIQUE CONSTRAINT, btree (id_usuario, id_jogo)
                -- Restrições de chave estrangeira:
                --     "biblioteca_id_jogo_fkey" FOREIGN KEY (id_jogo) REFERENCES jogo(id_jogo)
                --     "biblioteca_id_usuario_fkey" FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario)
                -- Referenciada por:
                --     TABLE "sessao_jogo" CONSTRAINT "sessao_jogo_id_biblioteca_fkey" FOREIGN KEY (id_biblioteca) REFERENCES biblioteca(id_biblioteca) ON DELETE CASCADE

            -- depois das alterações:
                --                                                       Tabela "public.biblioteca"
                --         Coluna        |            Tipo             | Ordenação | Pode ser nulo |                      Padrão
                -- ----------------------+-----------------------------+-----------+---------------+---------------------------------------------------
                --  id_biblioteca        | integer                     |           | not null      | nextval('biblioteca_id_biblioteca_seq'::regclass)
                --  id_usuario           | integer                     |           | not null      |
                --  id_jogo              | integer                     |           | not null      |
                --  data_aquisicao       | date                        |           | not null      | CURRENT_DATE
                --  tempo_total_minutos  | integer                     |           | not null      | 0
                --  status_item          | character varying(20)       |           | not null      | 'ativo'::character varying
                --  avaliacao_nota       | integer                     |           |               |
                --  avaliacao_comentario | character varying(1000)     |           |               |
                --  data_avaliacao       | timestamp without time zone |           |               |
                -- índices:
                --     "biblioteca_pkey" PRIMARY KEY, btree (id_biblioteca)
                --     "biblioteca_id_usuario_id_jogo_key" UNIQUE CONSTRAINT, btree (id_usuario, id_jogo)
                -- Restrições de verificaþÒo:
                --     "check_avaliacao_consistente" CHECK (avaliacao_nota IS NULL AND avaliacao_comentario IS NULL AND data_avaliacao IS NULL OR avaliacao_nota IS NOT NULL AND data_avaliacao IS NOT NULL)
                --     "check_avaliacao_nota" CHECK (avaliacao_nota >= 1 AND avaliacao_nota <= 5)
                -- Restrições de chave estrangeira:
                --     "biblioteca_id_jogo_fkey" FOREIGN KEY (id_jogo) REFERENCES jogo(id_jogo)
                -- Referenciada por:
                --     TABLE "sessao_jogo" CONSTRAINT "sessao_jogo_id_biblioteca_fkey" FOREIGN KEY (id_biblioteca) REFERENCES biblioteca(id_biblioteca) ON DELETE CASCADE
        -- #endregion
        
    -- #=========================================================#

        -- #region SESSÃO_JOGO 
        ALTER TABLE sessao_jogo 
                        ADD CONSTRAINT check_sessao_datas CHECK (data_fim IS NULL OR data_fim >= data_inicio),
                                            ADD CONSTRAINT check_duracao_minutos CHECK (duracao_minutos >= 0);
        
            -- antes das alterações:
                --                                                  Tabela "public.sessao_jogo"
                --      Coluna      |            Tipo             | Ordenação | Pode ser nulo |                     Padrão
                -- -----------------+-----------------------------+-----------+---------------+------------------------------------------------
                --  id_sessao       | integer                     |           | not null      | nextval('sessao_jogo_id_sessao_seq'::regclass)
                --  id_biblioteca   | integer                     |           | not null      |
                --  data_inicio     | timestamp without time zone |           | not null      | CURRENT_TIMESTAMP
                --  data_fim        | timestamp without time zone |           |               |
                --  duracao_minutos | integer                     |           |               |
                -- índices:
                --     "sessao_jogo_pkey" PRIMARY KEY, btree (id_sessao)
                -- Restrições de chave estrangeira:
                --     "sessao_jogo_id_biblioteca_fkey" FOREIGN KEY (id_biblioteca) REFERENCES biblioteca(id_biblioteca) ON DELETE CASCADE
            
            -- depois das alterações:
                --                                                  Tabela "public.sessao_jogo"
                --      Coluna      |            Tipo             | OrdenaþÒo | Pode ser nulo |                     Padrão
                -- -----------------+-----------------------------+-----------+---------------+------------------------------------------------
                --  id_sessao       | integer                     |           | not null      | nextval('sessao_jogo_id_sessao_seq'::regclass)
                --  id_biblioteca   | integer                     |           | not null      |
                --  data_inicio     | timestamp without time zone |           | not null      | CURRENT_TIMESTAMP
                --  data_fim        | timestamp without time zone |           |               |
                --  duracao_minutos | integer                     |           |               |
                -- ═ndices:
                --     "sessao_jogo_pkey" PRIMARY KEY, btree (id_sessao)
                -- Restriþ§es de verificaþÒo:
                --     "check_duracao_minutos" CHECK (duracao_minutos >= 0)
                --     "check_sessao_datas" CHECK (data_fim IS NULL OR data_fim >= data_inicio)
                -- Restriþ§es de chave estrangeira:
                --     "sessao_jogo_id_biblioteca_fkey" FOREIGN KEY (id_biblioteca) REFERENCES biblioteca(id_biblioteca) ON DELETE CASCADE
        -- #endregion
    -- #endregion

    -- #=========================================================#