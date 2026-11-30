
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

    -- #=========================================================#

        -- Q-002: Retornar o nome, valor e desenvolvedor de cada  
        -- jogo lançado no primeiro semestre do ano de 2026.

        SELECT j.nome_jogo, j.preco_jogo, j.data_lancamento, d.nome_desenvolvedor
        FROM jogo j JOIN desenvolvedor d ON j.id_desenvolvedor = d.id_desenvolvedor
        WHERE j.data_lancamento BETWEEN '2026-01-01' AND '2026-06-30';

    -- #=========================================================#
       
        -- Q-003: Retornar pagamentos que não foram aprovados (que
        -- estão como pendentes ou estornados).

        SELECT * FROM pagamento
        WHERE status_pagamento IN ('pendente', 'estornado')
        ORDER BY valor_pago ASC;

    -- #=========================================================#
        
        -- Q-004: Retornar o nome, valor e classificação etária dos
        -- jogos cujo o nome do jogo comece com a letra 'C'.

        SELECT nome_jogo, preco_jogo, classificacao_etaria 
        FROM jogo
        WHERE nome_jogo LIKE 'C%';

    -- #=========================================================#
        
        -- Q-005: Retornar o nome, o usuário, o desenvolvedor e o
        -- tempo de jogo dos 5 jogos mais jogados

        SELECT j.nome_jogo, u.nome_usuario, d.nome_desenvolvedor, b.tempo_total_minutos
        FROM biblioteca b JOIN jogo j ON b.id_jogo = j.id_jogo
        JOIN desenvolvedor d ON j.id_desenvolvedor = d.id_desenvolvedor
        JOIN usuario u ON b.id_usuario = u.id_usuario
        ORDER BY b.tempo_total_minutos DESC, b.id_biblioteca
        LIMIT 5;

    -- #=========================================================#
        
        -- Q-006: Retornar o nome do jogo, o nome do desenvolvedor
        -- o preço e a classificação etária de jogos marcados com 
        -- '18+'.

        SELECT j.nome_jogo, d.nome_desenvolvedor, j.preco_jogo, j.classificacao_etaria
        FROM jogo j JOIN desenvolvedor d ON j.id_desenvolvedor = d.id_desenvolvedor
        WHERE classificacao_etaria = '18+' ORDER BY preco_jogo DESC;

    -- #=========================================================#
        
        -- Q-007: Retornar o nome do jogo, o gênero e o desenvolvedor
        -- de jogos associados ao gênero 'Terror'.

        SELECT j.nome_jogo, g.nome_genero, d.nome_desenvolvedor
        FROM jogo j JOIN desenvolvedor d ON j.id_desenvolvedor = d.id_desenvolvedor
        JOIN jogo_genero jg ON j.id_jogo = jg.id_jogo
        JOIN genero g ON jg.id_genero = g.id_genero
        WHERE g.nome_genero = 'Terror';

    -- #=========================================================#
        
        -- Q-008: Retornar jogos que não foram vendidos.

        SELECT j.nome_jogo, j.data_lancamento, j.preco_jogo
        FROM jogo j LEFT JOIN item_compra ic ON j.id_jogo = ic.id_jogo
        WHERE ic.id_compra IS NULL;

    -- #=========================================================#
        
        -- Q-009: Retornar estatísticas (jogo mais caro, jogo mais
        -- barato, média de preço e quantidade de jogos publicados
        -- por desenvolvedor) de jogos agrupadas por desenvolvedor.

        SELECT d.nome_desenvolvedor, 
        COUNT(j.id_jogo) AS qtd_jogos, 
        ROUND(AVG(j.preco_jogo),2) AS media_preco, 
                MIN(j.preco_jogo) AS mais_barato, 
                MAX(j.preco_jogo) AS mais_caro
        FROM desenvolvedor d JOIN jogo j ON d.id_desenvolvedor = j.id_desenvolvedor
        GROUP BY d.id_desenvolvedor, d.nome_desenvolvedor
        ORDER BY media_preco DESC;

    -- #=========================================================#
        
        -- Q-010: Retornar estatísticas da biblioteca dos usuários
        -- por status dos itens (quantidade total de itens e tempo
        -- total em minutos)

        SELECT status_item_compra,
        COUNT(*) AS qtd_itens,
        SUM(tempo_total_minutos) AS minutos_totais
        FROM biblioteca 
        GROUP BY status_item_compra
        ORDER BY qtd_itens DESC;

    -- #=========================================================#
        
        -- Q-011: Retornar usuários com mais de 2 compras com status
        -- 'concluida' e com mais de 300,00 reais gastos.

        SELECT u.nome_usuario,
        COUNT(c.id_compra) AS qtd_compras,
        SUM(c.valor_total) AS total_gasto
        FROM usuario u JOIN compra c ON u.id_usuario = c.id_usuario
        WHERE c.status_compra = 'concluida'
        GROUP BY u.id_usuario, u.nome_usuario
        HAVING COUNT(c.id_compra) >= 2 AND SUM(c.valor_total) > 300
        ORDER BY total_gasto DESC;

    -- #=========================================================#
        
        -- Q-012: Retornar os jogos com preços acima da média geral
        -- que tenham pelo menos uma avaliação.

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
    -- #endregion

    -- #=========================================================#
