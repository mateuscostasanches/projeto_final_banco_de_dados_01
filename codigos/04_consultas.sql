
--     #=========================================================#
--     @  PROJETO FINAL DA DISCIPLINA DE BANCO DE DADOS I        @
--     @  SISTEMA DE BANCO DE DADOS: LOJA DE VIDEOGAMES          @
--     @  DISCENTE: MATEUS COSTA SANCHES                         @
--     @  PRONTUÁRIO: BI3032558                                  @
--     #-========================================================#
--     @  04_consultas.sql - CONSULTAS DOS DADOS DO BANCO        @
--     #-========================================================#

    -- #=========================================================#

    -- #region CONSULTAS DO BANCO 
        -- Q-001: Retornar o id, o nome, o email, o status e o país 
        -- dos usuários com status 'ativo' e que moram no Brasil.
    
        SELECT id_usuario, nome_usuario, email_usuario, status_perfil, pais 
        FROM usuario 
        WHERE status_perfil = 'ativo' AND pais = 'Brasil';

        -- Resultado da Consulta:
            --  id_usuario | nome_usuario  |       email_usuario       | status_perfil |  pais
            -- ------------+---------------+---------------------------+---------------+--------
            --           1 | lucas_silva   | lucas.silva@exemplo.com   | ativo         | Brasil
            --           2 | ana_pereira   | ana.pereira@exemplo.com   | ativo         | Brasil
            --           5 | diego_alves   | diego.alves@exemplo.com   | ativo         | Brasil
            --           7 | julia_martins | julia.martins@exemplo.com | ativo         | Brasil
            --           8 | pedro_santos  | pedro.santos@exemplo.com  | ativo         | Brasil
            --          13 | larissa_matos | larissa.matos@exemplo.com | ativo         | Brasil
            --          15 | enzo_barros   | enzo.barros@exemplo.com   | ativo         | Brasil
            -- (7 linhas)

    -- #=========================================================#

        -- Q-002: Retornar o nome, valor e desenvolvedor de cada  
        -- jogo lançado no primeiro semestre do ano de 2026.

        SELECT j.nome_jogo, j.preco_jogo, j.data_lancamento, d.nome_desenvolvedor
        FROM jogo j JOIN desenvolvedor d ON j.id_desenvolvedor = d.id_desenvolvedor
        WHERE j.data_lancamento BETWEEN '2026-01-01' AND '2026-06-30';

        -- Resultado da Consulta:
            --       nome_jogo      | preco_jogo | data_lancamento | nome_desenvolvedor
            -- ---------------------+------------+-----------------+--------------------
            --  Sombras de Solaria  |     139.90 | 2026-04-10      | Estúdio Aurora
            --  Sangue e Aço        |     169.90 | 2026-02-27      | Kurogane Works
            --  Colônia Estelar     |     119.50 | 2026-01-18      | Valhalla Byte
            --  Fjord Defenders     |      79.90 | 2026-05-21      | Valhalla Byte
            --  Jardim das Marés    |      59.90 | 2026-03-02      | Sol Nascente Lab
            --  Pequenos Passos     |      29.90 | 2026-04-28      | Sol Nascente Lab
            --  Capoeira Cósmica    |      94.90 | 2026-06-18      | Sol Nascente Lab
            --  Torre do Relojoeiro |      64.90 | 2026-06-30      | Aether Forge
            --  Vinhedo Encantado   |      39.90 | 2026-03-25      | Mistral Games
            -- (9 linhas)

    -- #=========================================================#
       
        -- Q-003: Retornar pagamentos que não foram aprovados (que
        -- estão como pendentes ou estornados).
        -- 'P006: Quais pagamentos não foram aprovados (estornados
        --  ou pendentes)?'

        SELECT * FROM pagamento
        WHERE status_pagamento IN ('pendente', 'estornado')
        ORDER BY valor_pago ASC;

        -- Resultado da Consulta:
            --  id_pagamento | id_compra | metodo_pagamento | valor_pago | status_pagamento |   data_pagamento
            -- --------------+-----------+------------------+------------+------------------+---------------------
            --             6 |         6 | cartao_debito    |      59.90 | estornado        | 2026-04-05 10:00:00
            --            14 |        14 | cartao_credito   |      79.90 | estornado        | 2026-06-09 10:00:00
            --            13 |        13 | cartao_credito   |      94.90 | estornado        | 2026-06-24 09:00:00
            --             5 |         5 | boleto           |     119.50 | pendente         | 2026-11-10 11:31:00
            --            30 |        30 | boleto           |     129.00 | pendente         | 2026-11-22 08:16:00
            --            17 |        17 | pix              |     129.00 | estornado        | 2026-08-18 12:00:00
            --            20 |        20 | pix              |     139.80 | estornado        | 2026-10-05 15:20:00
            --            29 |        29 | boleto           |     159.90 | pendente         | 2026-11-20 10:01:00
            --            15 |        15 | cartao_debito    |     159.90 | estornado        | 2026-07-14 10:30:00
            -- (9 linhas)

    -- #=========================================================#
        
        -- Q-004: Retornar o nome, valor e classificação etária dos
        -- jogos cujo o nome do jogo comece com a letra 'C'.

        SELECT nome_jogo, preco_jogo, classificacao_etaria 
        FROM jogo
        WHERE nome_jogo LIKE 'C%';

        -- Resultado da Consulta:
            --       nome_jogo      | preco_jogo | classificacao_etaria
            -- ---------------------+------------+----------------------
            --  Crônicas de Solaria |     149.90 | 14+
            --  Corrida Neon 2099   |      89.90 | 12+
            --  Colônia Estelar     |     119.50 | 10+
            --  Capoeira Cósmica    |      94.90 | 12+
            --  Cidade Pixelada     |      54.90 | livre
            -- (5 linhas)

    -- #=========================================================#
        
        -- Q-005: Retornar o nome, o usuário, o desenvolvedor e o
        -- tempo de jogo dos 5 jogos mais jogados
        -- 'P002: Quais os jogos mais jogados e por quais usuários?'

        SELECT j.nome_jogo, u.nome_usuario, d.nome_desenvolvedor, b.tempo_total_minutos
        FROM biblioteca b JOIN jogo j ON b.id_jogo = j.id_jogo
        JOIN desenvolvedor d ON j.id_desenvolvedor = d.id_desenvolvedor
        JOIN usuario u ON b.id_usuario = u.id_usuario
        ORDER BY b.tempo_total_minutos DESC, b.id_biblioteca
        LIMIT 5;

        -- Resultado da Consulta:
            --       nome_jogo      |  nome_usuario  | nome_desenvolvedor | tempo_total_minutos
            -- ---------------------+----------------+--------------------+---------------------
            --  Lendas do Norte     | diego_alves    | Norte Digital      |                 450
            --  Crônicas de Solaria | lucas_silva    | Estúdio Aurora     |                 420
            --  Dragões de Cristal  | sofia_nogueira | Mistral Games      |                 420
            --  Crônicas de Solaria | camila_rocha   | Estúdio Aurora     |                 420
            --  Sangue e Aço        | larissa_matos  | Kurogane Works     |                 390
            -- (5 linhas)

    -- #=========================================================#
        
        -- Q-006: Retornar o nome do jogo, o nome do desenvolvedor
        -- o preço e a classificação etária de jogos marcados com 
        -- '18+'.

        SELECT j.nome_jogo, d.nome_desenvolvedor, j.preco_jogo, j.classificacao_etaria
        FROM jogo j JOIN desenvolvedor d ON j.id_desenvolvedor = d.id_desenvolvedor
        WHERE classificacao_etaria = '18+' ORDER BY preco_jogo DESC;

        -- Resultado da Consulta:
            --      nome_jogo      | nome_desenvolvedor | preco_jogo | classificacao_etaria
            -- --------------------+--------------------+------------+----------------------
            --  Sangue e Aço       | Kurogane Works     |     169.90 | 18+
            --  Eclipse Protocolo  | Aether Forge       |     159.90 | 18+
            --  Sombras de Solaria | Estúdio Aurora     |     139.90 | 18+
            --  Abismo Gélido      | Valhalla Byte      |     129.00 | 18+
            -- (4 linhas)

    -- #=========================================================#
        
        -- Q-007: Retornar o nome do jogo, o gênero e o desenvolvedor
        -- de jogos associados ao gênero 'Terror'.

        SELECT j.nome_jogo, g.nome_genero, d.nome_desenvolvedor
        FROM jogo j JOIN desenvolvedor d ON j.id_desenvolvedor = d.id_desenvolvedor
        JOIN jogo_genero jg ON j.id_jogo = jg.id_jogo
        JOIN genero g ON jg.id_genero = g.id_genero
        WHERE g.nome_genero = 'Terror';

        -- Resultado da Consulta:
            --      nome_jogo      | nome_genero | nome_desenvolvedor
            -- --------------------+-------------+--------------------
            --  Sombras de Solaria | Terror      | Estúdio Aurora
            --  Abismo Gélido      | Terror      | Valhalla Byte
            -- (2 linhas)

    -- #=========================================================#
        
        -- Q-008: Retornar jogos que não foram vendidos.
        -- 'P001: Quais os jogos no catálogo que nunca foram vendidos?'

        SELECT j.nome_jogo, j.data_lancamento, j.preco_jogo
        FROM jogo j LEFT JOIN item_compra ic ON j.id_jogo = ic.id_jogo
        WHERE ic.id_compra IS NULL;

        -- Resultado da Consulta:
            --      nome_jogo     | data_lancamento | preco_jogo
            -- -------------------+-----------------+------------
            --  Fábrica de Sonhos | 2026-11-05      |      44.90
            -- (1 linha)

    -- #=========================================================#
        
        -- Q-009: Retornar estatísticas (jogo mais caro, jogo mais
        -- barato, média de preço e quantidade de jogos publicados
        -- por desenvolvedor) de jogos agrupadas por desenvolvedor.
        -- 'P004: Como se distribuem preço e quantidade de jogos
        -- por desenvolvedor?'

        SELECT d.nome_desenvolvedor, 
        COUNT(j.id_jogo) AS qtd_jogos, 
        ROUND(AVG(j.preco_jogo),2) AS media_preco, 
                MIN(j.preco_jogo) AS mais_barato, 
                MAX(j.preco_jogo) AS mais_caro
        FROM desenvolvedor d JOIN jogo j ON d.id_desenvolvedor = j.id_desenvolvedor
        GROUP BY d.id_desenvolvedor, d.nome_desenvolvedor
        ORDER BY media_preco DESC;

        -- Resultado da Consulta:
            --  nome_desenvolvedor | qtd_jogos | media_preco | mais_barato | mais_caro
            -- --------------------+-----------+-------------+-------------+-----------
            --  Kurogane Works     |         3 |      139.60 |       49.90 |    199.00
            --  Estúdio Aurora     |         3 |      126.57 |       89.90 |    149.90
            --  Norte Digital      |         2 |      124.45 |       69.90 |    179.00
            --  Aether Forge       |         2 |      112.40 |       64.90 |    159.90
            --  Valhalla Byte      |         3 |      109.47 |       79.90 |    129.00
            --  Mistral Games      |         2 |       74.90 |       39.90 |    109.90
            --  Sol Nascente Lab   |         3 |       61.57 |       29.90 |     94.90
            --  Pixel Cometa       |         3 |       58.23 |       44.90 |     74.90
            -- (8 linhas)

    -- #=========================================================#
        
        -- Q-010: Retornar estatísticas da biblioteca dos usuários
        -- por status dos itens (quantidade total de itens e tempo
        -- total em minutos)

        SELECT status_item,
        COUNT(*) AS qtd_itens,
        SUM(tempo_total_minutos) AS minutos_totais
        FROM biblioteca 
        GROUP BY status_item
        ORDER BY qtd_itens DESC;

        -- Resultado da Consulta:
            --  status_item | qtd_itens | minutos_totais
            -- -------------+-----------+----------------
            --  ativa       |        32 |           6245
            --  inativa     |        12 |           1160
            -- (2 linhas)

    -- #=========================================================#
        
        -- Q-011: Retornar usuários com 2 ou + compras com status
        -- 'concluida' e com mais de 300,00 reais gastos.
        -- 'P003: Quais usuários mais gastaram em compras concluídas?'
        
        SELECT u.nome_usuario,
        COUNT(c.id_compra) AS qtd_compras,
        SUM(c.valor_total) AS total_gasto
        FROM usuario u JOIN compra c ON u.id_usuario = c.id_usuario
        WHERE c.status_compra = 'concluida'
        GROUP BY u.id_usuario, u.nome_usuario
        HAVING COUNT(c.id_compra) >= 2 AND SUM(c.valor_total) > 300
        ORDER BY total_gasto DESC;

        -- Resultado da Consulta:
            --  nome_usuario  | qtd_compras | total_gasto
            -- ---------------+-------------+-------------
            --  lucas_silva   |           3 |      641.71
            --  larissa_matos |           2 |      567.70
            --  julia_martins |           2 |      355.31
            -- (3 linhas)

    -- #=========================================================#
        
        -- Q-012: Retornar os jogos com preços acima da média geral
        -- que tenham pelo menos uma avaliação.
        -- 'P005: Entre os jogos acima da média de preços, quais 
        -- possuem nota e avaliação?'

        SELECT j.nome_jogo,
        d.nome_desenvolvedor,
        j.preco_jogo,
        COUNT(b.avaliacao_nota) AS qtd_avaliacoes,
        ROUND(AVG(b.avaliacao_nota), 2) AS nota_media
        FROM jogo j JOIN desenvolvedor d ON j.id_desenvolvedor = d.id_desenvolvedor
        JOIN biblioteca b ON j.id_jogo = b.id_jogo
        WHERE j.preco_jogo > (SELECT AVG(preco_jogo) FROM jogo)
        GROUP BY j.id_jogo, j.nome_jogo, d.nome_desenvolvedor, j.preco_jogo
        HAVING COUNT(b.avaliacao_nota) >= 1
        ORDER BY nota_media DESC, j.nome_jogo;

        -- Resultado da Consulta:
            --       nome_jogo       | nome_desenvolvedor | preco_jogo | qtd_avaliacoes | nota_media
            -- ----------------------+--------------------+------------+----------------+------------
            --  Crônicas de Solaria  | Estúdio Aurora     |     149.90 |              3 |       4.33
            --  Dragões de Cristal   | Mistral Games      |     109.90 |              1 |       4.00
            --  Lendas do Norte      | Norte Digital      |     179.00 |              2 |       4.00
            --  Sombras de Solaria   | Estúdio Aurora     |     139.90 |              1 |       4.00
            --  Abismo Gélido        | Valhalla Byte      |     129.00 |              2 |       3.50
            --  Lâmina do Crepúsculo | Kurogane Works     |     199.00 |              1 |       3.00
            --  Sangue e Aço         | Kurogane Works     |     169.90 |              2 |       3.00
            --  Colônia Estelar      | Valhalla Byte      |     119.50 |              1 |       2.00
            --  Eclipse Protocolo    | Aether Forge       |     159.90 |              1 |       2.00
            -- (9 linhas)
    -- #endregion

    -- #=========================================================#