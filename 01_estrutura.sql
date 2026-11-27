
--     #=========================================================#
--     @  PROJETO FINAL DA DISCIPLINA DE BANCO DE DADOS I        @
--     @  SISTEMA DE BANCO DE DADOS: LOJA DE VIDEOGAMES          @
--     @  DOCENTE: MATEUS COSTA SANCHES                          @
--     @  PRONTUÁRIO: BI3032558                                  @
--     #=========================================================#
--     @  01_estrutura.sql - CRIAÇÃO DAS TABELAS DO BANCO        @
--     #=========================================================#

    -- #=========================================================#

    -- #region CRIAÇÃO E CONEXÃO DO BANCO DE DADOS PSQL
        CREATE DATABASE projeto_final_bd01;
        \c projeto_final_bd01;
    -- #endregion

    -- #=========================================================#

    -- #region CRIAÇÃO DAS TABELAS DO BANCO DE DADOS
        CREATE TABLE desenvolvedor
        (
            id_desenvolvedor     SERIAL            PRIMARY KEY,
            nome_desenvolvedor   VARCHAR(150)  UNIQUE NOT NULL,
            email_desenvolvedor  VARCHAR(150)  UNIQUE NOT NULL,
            senha_desenvolvedor  VARCHAR(255)         NOT NULL,
            pais                 VARCHAR(100)         NOT NULL,
            data_cadastro        DATE                 NOT NULL DEFAULT CURRENT_DATE
        );

    -- #=========================================================#

        CREATE TABLE usuario
        (
            id_usuario          SERIAL             PRIMARY KEY,
            nome_usuario        VARCHAR(150)   UNIQUE NOT NULL,
            email_usuario       VARCHAR(150)   UNIQUE NOT NULL,
            senha_usuario       VARCHAR(255)          NOT NULL,
            pais                VARCHAR(100)          NOT NULL,
            saldo_carteira      DECIMAL(10,2)         NOT NULL DEFAULT 0.00,
            status_perfil       VARCHAR(20)           NOT NULL DEFAULT 'ativo',
            privacidade_perfil  VARCHAR(20)           NOT NULL DEFAULT 'público',
            data_nascimento     DATE                  NOT NULL,
            data_cadastro       DATE                  NOT NULL DEFAULT CURRENT_DATE
        );

    -- #=========================================================#

        CREATE TABLE jogo
        (
            id_jogo           SERIAL             PRIMARY KEY,
            id_desenvolvedor  INTEGER               NOT NULL,
            nome_jogo         VARCHAR(150)   UNIQUE NOT NULL,
            descricao         VARCHAR(500)          NOT NULL,
            data_lancamento   DATE                  NOT NULL,
            preco_jogo        DECIMAL(10,2)         NOT NULL DEFAULT 0.00,

            FOREIGN KEY (id_desenvolvedor) REFERENCES desenvolvedor (id_desenvolvedor)
        );
    
    -- #========================================================#

        CREATE TABLE genero
        (
            id_genero    SERIAL            PRIMARY KEY,
            nome_genero  VARCHAR(100)  UNIQUE NOT NULL
        );

    -- #=========================================================#

        CREATE TABLE jogo_genero
        (
            id_jogo    INTEGER  NOT NULL,
            id_genero  INTEGER  NOT NULL,

            PRIMARY KEY (id_jogo, id_genero),
            FOREIGN KEY (id_jogo) REFERENCES jogo (id_jogo) ON DELETE CASCADE,
            FOREIGN KEY (id_genero) REFERENCES genero (id_genero) ON DELETE RESTRICT
        );

    -- #=========================================================#

        CREATE TABLE compra
        (
            id_compra      SERIAL      PRIMARY KEY,
            id_usuario     INTEGER        NOT NULL,
            valor_total    DECIMAL(10,2)  NOT NULL DEFAULT 0.00,
            status_compra  VARCHAR(20)    NOT NULL DEFAULT 'pendente',
            data_compra    TIMESTAMP      NOT NULL DEFAULT CURRENT_TIMESTAMP,

            FOREIGN KEY (id_usuario) REFERENCES usuario (id_usuario)
        );

    -- #=========================================================#

        CREATE TABLE item_compra
        (
            id_compra       INTEGER        NOT NULL,
            id_jogo         INTEGER        NOT NULL,
            preco_unitario  DECIMAL(10,2)  NOT NULL,
            desconto        DECIMAL(10,2)  NOT NULL DEFAULT 0.00,
            status_item     VARCHAR(20)    NOT NULL DEFAULT 'ativo',

            PRIMARY KEY (id_compra, id_jogo),
            FOREIGN KEY (id_jogo) REFERENCES jogo (id_jogo),
            FOREIGN KEY (id_compra) REFERENCES compra (id_compra) ON DELETE CASCADE
        );

    -- #=========================================================#

        CREATE TABLE pagamento
        (
            id_pagamento      SERIAL      PRIMARY KEY,
            id_compra         INTEGER        NOT NULL,
            metodo_pagamento  VARCHAR(20)    NOT NULL,
            valor_pago        DECIMAL(10,2)  NOT NULL,
            status_pagamento  VARCHAR(20)    NOT NULL DEFAULT 'pendente',
            data_pagamento    TIMESTAMP      NOT NULL DEFAULT CURRENT_TIMESTAMP,

            FOREIGN KEY (id_compra) REFERENCES compra (id_compra)
        );

    -- #=========================================================#

            CREATE TABLE biblioteca
            (
                id_biblioteca       SERIAL    PRIMARY KEY,
                id_usuario          INTEGER      NOT NULL,
                id_jogo             INTEGER      NOT NULL,
                data_aquisicao      DATE         NOT NULL DEFAULT CURRENT_DATE,
                tempo_total_minutos INTEGER      NOT NULL DEFAULT 0,
                status_item         VARCHAR(20)  NOT NULL DEFAULT 'ativo',

                UNIQUE (id_usuario, id_jogo),
                FOREIGN KEY (id_jogo) REFERENCES jogo (id_jogo),
                FOREIGN KEY (id_usuario) REFERENCES usuario (id_usuario)
            );

    -- #=========================================================#

        CREATE TABLE sessao_jogo
        (
            id_sessao        SERIAL  PRIMARY KEY,
            id_biblioteca    INTEGER    NOT NULL,
            data_inicio      TIMESTAMP  NOT NULL DEFAULT CURRENT_TIMESTAMP,
            data_fim         TIMESTAMP,
            duracao_minutos  INTEGER,

            FOREIGN KEY (id_biblioteca) REFERENCES biblioteca (id_biblioteca) ON DELETE CASCADE
        );
-- #endregion

    -- #=========================================================#

    -- #region RESULTADO PSQL

    -- projeto_final_bd01=# \dt
    --                    List of tables
    --  Esquema |     Nome      |  Tipo  |   Dono
    -- ---------+---------------+--------+----------
    --  public  | biblioteca    | tabela | postgres
    --  public  | compra        | tabela | postgres
    --  public  | desenvolvedor | tabela | postgres
    --  public  | genero        | tabela | postgres
    --  public  | item_compra   | tabela | postgres
    --  public  | jogo          | tabela | postgres
    --  public  | jogo_genero   | tabela | postgres
    --  public  | pagamento     | tabela | postgres
    --  public  | sessao_jogo   | tabela | postgres
    --  public  | usuario       | tabela | postgres
    -- (10 linhas)

-- #endregion 

    -- #=========================================================#