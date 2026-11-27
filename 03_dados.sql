
--     #=========================================================#
--     @  PROJETO FINAL DA DISCIPLINA DE BANCO DE DADOS I        @
--     @  SISTEMA DE BANCO DE DADOS: LOJA DE VIDEOGAMES          @
--     @  DOCENTE: MATEUS COSTA SANCHES                          @
--     @  PRONTUÁRIO: BI3032558                                  @
--     #=========================================================#
--     @  03_dados.sql - POPULANDO TUPLAS COM DADOS NO BANCO     @
--     #=========================================================#

    -- #=========================================================#

    -- #region INSERTS NO BANCO DE DADOS
        -- #region DESENVOLVEDOR
        INSERT INTO desenvolvedor (nome_desenvolvedor, email_desenvolvedor, senha_desenvolvedor, pais, data_cadastro)
        VALUES ('Estúdio Aurora',    'contato@estudioaurora.exemplo',   'hash_dev_001',  'Brasil',    '2025-01-10'),
               ('Norte Digital',     'equipe@nortedigital.exemplo',     'hash_dev_002',  'Portugal',  '2025-02-18'),
               ('Kurogane Works',    'hello@kuroganeworks.exemplo',     'hash_dev_003',  'Japão',     '2025-03-05'),
               ('Valhalla Byte',     'info@valhallabyte.exemplo',       'hash_dev_004',  'Suécia',    '2025-04-22'),
               ('Sol Nascente Lab',  'contato@solnascentelab.exemplo',  'hash_dev_005',  'Brasil',    '2025-06-15'),
               ('Pixel Cometa',      'contato@pixelcometa.exemplo',     'hash_dev_006',  'Brasil',    '2025-07-30'),
               ('Aether Forge',      'team@aetherforge.exemplo',        'hash_dev_007',  'Canadá',    '2025-09-09'),
               ('Mistral Games',     'bonjour@mistralgames.exemplo',    'hash_dev_008',  'França',    '2025-11-14');
        -- #endregion

    -- #-========================================================#

        -- #region USUARIO
        INSERT INTO usuario (nome_usuario, email_usuario, senha_usuario, pais, saldo_carteira, status_perfil, privacidade_perfil, data_nascimento, data_cadastro)
        VALUES ('lucas_silva',      'lucas.silva@exemplo.com',      'hash_usr_001',  'Brasil',    150.00,  'ativo',    'público',  '1999-04-12',  '2025-05-01'),
               ('ana_pereira',      'ana.pereira@exemplo.com',      'hash_usr_002',  'Brasil',     35.50,  'ativo',    'privado',  '2001-08-25',  '2025-06-10'),
               ('rafael_costa',     'rafael.costa@exemplo.com',     'hash_usr_003',  'Portugal',    0.00,  'ativo',    'público',  '1996-11-03',  '2025-07-19'),
               ('beatriz_lima',     'beatriz.lima@exemplo.com',     'hash_usr_004',  'Brasil',     80.00,  'banido',   'público',  '2002-01-14',  '2025-08-02'),
               ('diego_alves',      'diego.alves@exemplo.com',      'hash_usr_005',  'Brasil',     12.00,  'ativo',    'público',  '2004-09-30',  '2025-09-12'),
               ('camila_rocha',     'camila.rocha@exemplo.com',     'hash_usr_006',  'Canadá',     60.00,  'inativo',  'privado',  '1997-06-21',  '2025-10-01'),
               ('julia_martins',    'julia.martins@exemplo.com',    'hash_usr_007',  'Brasil',    220.00,  'ativo',    'público',  '1998-03-17',  '2025-10-15'),
               ('pedro_santos',     'pedro.santos@exemplo.com',     'hash_usr_008',  'Brasil',     45.75,  'ativo',    'privado',  '2003-12-05',  '2025-10-28'),
               ('marina_ferreira',  'marina.ferreira@exemplo.com',  'hash_usr_009',  'Portugal',  300.00,  'ativo',    'público',  '1995-07-09',  '2025-11-04'),
               ('thiago_oliveira',  'thiago.oliveira@exemplo.com',  'hash_usr_010',  'Brasil',      0.00,  'banido',   'privado',  '2000-02-28',  '2025-11-20'),
               ('sofia_nogueira',   'sofia.nogueira@exemplo.com',   'hash_usr_011',  'Canadá',     99.99,  'ativo',    'público',  '2005-05-19',  '2025-12-03'),
               ('gabriel_ramos',    'gabriel.ramos@exemplo.com',    'hash_usr_012',  'Brasil',     18.40,  'inativo',  'público',  '1994-10-11',  '2025-12-18'),
               ('larissa_matos',    'larissa.matos@exemplo.com',    'hash_usr_013',  'Brasil',    510.00,  'ativo',    'privado',  '2007-08-22',  '2026-01-09'),
               ('bruno_teixeira',   'bruno.teixeira@exemplo.com',   'hash_usr_014',  'Portugal',   75.25,  'ativo',    'público',  '1993-01-30',  '2026-02-14'),
               ('enzo_barros',      'enzo.barros@exemplo.com',      'hash_usr_015',  'Brasil',     20.00,  'ativo',    'público',  '2011-06-02',  '2026-03-20');
        -- #endregion
        
    -- #=========================================================#

        -- #region JOGO
        INSERT INTO jogo (id_desenvolvedor, nome_jogo, descricao, data_lancamento, preco_jogo, classificacao_etaria)
        VALUES (1,  'Crônicas de Solaria',   'RPG de ação em um reino solar com exploração e combates dinâmicos.',              '2025-05-15',  149.90,    '14+'),
               (1,  'Corrida Neon 2099',     'Corridas urbanas futuristas com foco em velocidade e precisão.',                  '2025-08-20',   89.90,    '12+'),
               (1,  'Sombras de Solaria',    'Expansão sombria com masmorras malditas, chefes brutais e violência explícita.',  '2026-04-10',  139.90,    '18+'),
               (2,  'Rota das Especiarias',  'Simulação de comércio marítimo com diplomacia e gestão de frotas.',               '2025-11-12',   69.90,  'livre'),
               (2,  'Lendas do Norte',       'Aventura tática com foco em estratégia, turnos e gestão de tropas.',              '2025-09-10',  179.00,    '16+'),
               (3,  'Lâmina do Crepúsculo',  'Jogo de ação em ritmo acelerado com chefes desafiadores.',                        '2025-10-05',  199.00,    '16+'),
               (3,  'Sangue e Aço',          'Ação brutal com combate sangrento e narrativa adulta em um mundo em guerra.',     '2026-02-27',  169.90,    '18+'),
               (3,  'Kodama Quest',          'Plataforma colorida com espíritos da floresta e fases cooperativas leves.',       '2025-12-09',   49.90,  'livre'),
               (4,  'Colônia Estelar',       'Simulação e estratégia de construção de bases em outros planetas.',               '2026-01-18',  119.50,    '10+'),
               (4,  'Fjord Defenders',       'Tower defense cooperativo para defender vilarejos em fiordes nórdicos.',          '2026-05-21',   79.90,    '10+'),
               (4,  'Abismo Gélido',         'Terror de sobrevivência em uma estação polar isolada, com cenas perturbadoras.',  '2026-08-14',  129.00,    '18+'),
               (5,  'Jardim das Marés',      'Aventura relaxante de exploração costeira e resolução de enigmas.',               '2026-03-02',   59.90,  'livre'),
               (5,  'Pequenos Passos',       'Quebra-cabeças contemplativos e relaxantes para toda a família.',                 '2026-04-28',   29.90,  'livre'),
               (5,  'Capoeira Cósmica',      'Luta arcade ritmada com cenários e personagens inspirados no Brasil.',            '2026-06-18',   94.90,    '12+'),
               (6,  'Cidade Pixelada',       'Simulação de construção e gestão urbana em estilo pixel art.',                    '2025-12-20',   54.90,  'livre'),
               (6,  'Rua do Samba',          'Jogo musical de ritmo com batalhas de bateria e coreografias.',                   '2026-10-01',   74.90,    '12+'),
               (6,  'Fábrica de Sonhos',     'Simulação casual de gerenciar uma fábrica de brinquedos mágicos.',                '2026-11-05',   44.90,  'livre'),
               (7,  'Eclipse Protocolo',     'Tiro tático em primeira pessoa com missões de infiltração e violência intensa.',  '2026-07-09',  159.90,    '18+'),
               (7,  'Torre do Relojoeiro',   'Aventura narrativa com enigmas mecânicos e viagem no tempo.',                     '2026-06-30',   64.90,    '14+'),
               (8,  'Vinhedo Encantado',     'Fazenda e culinária com mini-jogos sazonais e personagens carismáticos.',         '2026-03-25',   39.90,  'livre'),
               (8,  'Dragões de Cristal',    'RPG por turnos com criaturas colecionáveis e batalhas estratégicas.',             '2026-09-03',  109.90,    '10+');
        -- #endregion

    -- #=========================================================#

        -- #region GENERO
        INSERT INTO genero (nome_genero)
        VALUES         ('RPG'),
                      ('Ação'),
                  ('Aventura'),
                 ('Simulação'),
                ('Estratégia'),
                   ('Corrida'),
                    ('Terror'),
                    ('Puzzle'),
                ('Plataforma'),
                      ('Luta'),
                     ('Ritmo'),
                      ('Tiro'),
                    ('Casual'),
               ('Cooperativo');
        -- #endregion

    -- #=========================================================#

        -- #region JOGO_GENERO
        INSERT INTO jogo_genero (id_jogo, id_genero)
        VALUES (1, 1), (1, 2), (1, 3),
                       (2, 2), (2, 3), 
                       (3, 1), (3, 4),         
                               (4, 2), 
                       (5, 4), (5, 5),        
                       (6, 3), (6, 5),
              (2, 6), (4, 10), (6, 8),
              (7, 1),  (7, 2), (7, 7),
                      (8, 4),  (8, 5),
                      (9, 2),  (9, 3),
           (10, 3), (10, 9), (10, 13),
                    (11, 5), (11, 14),
                     (12, 3), (12, 7),
                    (13, 8), (13, 13),
          (14, 2), (14, 10), (14, 11),
                    (15, 4), (15, 13),
           (16, 2), (16, 5), (16, 12),
                    (17, 4), (17, 13),
                     (18, 1), (18, 5),
                   (19, 11), (19, 13),
                     (20, 3), (20, 8),
                    (21, 4), (21, 13);     
        -- #endregion
        
    -- #=========================================================#
    
        -- #region COMPRA
        INSERT INTO compra (id_usuario, valor_total, status_compra, data_compra)
        VALUES (1,   149.90,  'concluida',    '2026-06-01 14:20:00'),
               (1,   179.00,  'concluida',    '2026-07-12 19:10:00'),
               (2,    71.92,  'concluida',    '2026-08-05 20:00:00'),
               (3,   199.00,  'concluida',    '2026-09-14 16:45:00'),
               (4,   119.50,  'pendente',     '2026-11-10 11:30:00'),
               (2,    59.90,  'reembolsada',  '2026-04-02 15:00:00'),
               (7,   226.31,  'concluida',    '2025-11-05 18:30:00'),
               (9,   119.80,  'concluida',    '2025-12-15 10:15:00'),
               (4,   104.80,  'concluida',    '2025-12-22 14:00:00'),
               (13,  278.80,  'concluida',    '2026-04-12 22:05:00'),
               (15,  124.70,  'concluida',    '2026-05-02 16:00:00'),
               (2,    79.80,  'concluida',    '2026-05-12 19:00:00'),
               (8,    94.90,  'reembolsada',  '2026-06-20 21:00:00'),
               (1,    79.90,  'reembolsada',  '2026-06-06 13:00:00'),
               (11,  159.90,  'reembolsada',  '2026-07-11 23:10:00'),
               (1,   312.81,  'concluida',    '2026-08-01 21:00:00'),
               (14,  129.00,  'reembolsada',  '2026-08-15 20:20:00'),
               (7,   129.00,  'concluida',    '2026-08-20 22:30:00'),
               (11,  289.00,  'concluida',    '2026-09-20 18:00:00'),
               (12,  139.80,  'reembolsada',  '2026-10-02 12:00:00'),
               (14,  159.80,  'concluida',    '2026-03-10 18:00:00'),
               (3,    85.41,  'concluida',    '2026-09-30 14:00:00'),
               (5,   144.80,  'concluida',    '2026-07-15 20:00:00'),
               (9,    94.90,  'concluida',    '2026-07-02 11:00:00'),
               (13,  288.90,  'concluida',    '2026-09-05 23:00:00'),
               (6,   149.90,  'concluida',    '2026-01-20 09:30:00'),
               (12,  119.50,  'concluida',    '2026-02-10 17:00:00'),
               (10,  169.90,  'concluida',    '2026-03-05 22:00:00'),
               (9,   159.90,  'pendente',     '2026-11-20 10:00:00'),
               (3,   129.00,  'pendente',     '2026-11-22 08:15:00'),
               (5,   152.15,  'concluida',    '2026-10-20 18:30:00'),
               (2,   109.90,  'concluida',    '2026-10-15 16:00:00'),
               (8,    94.80,  'concluida',    '2026-04-15 15:00:00');
        -- #endregion

    -- #=========================================================#

        -- #region ITEM_COMPRA
        INSERT INTO item_compra (id_compra, id_jogo, preco_unitario, desconto, status_item)
        VALUES (1,  1,  149.90,   0.00,         'ativo'),
               (2,  3,  179.00,   0.00,         'ativo'),
               (3,  2,   89.90,  17.98,         'ativo'),
               (4,  4,  199.00,   0.00,         'ativo'),
               (5,  5,  119.50,   0.00,         'ativo'),
               (6,  6,   59.90,   0.00,   'reembolsado'),
               (7,   1,  149.90,   0.00,        'ativo'),
               (7,   2,   89.90,  13.49,        'ativo'),
               (8,   8,   69.90,   0.00,        'ativo'),
               (8,  10,   49.90,   0.00,        'ativo'),
               (9,  10,   49.90,   0.00,        'ativo'),
               (9,  15,   54.90,   0.00,        'ativo'),
               (10,  9,  169.90,  17.00,        'ativo'),
               (10,  7,  139.90,  14.00,        'ativo'),
               (11, 13,   29.90,   0.00,        'ativo'),
               (11, 15,   54.90,   0.00,        'ativo'),
               (11, 17,   39.90,   0.00,        'ativo'),
               (12, 10,   49.90,   0.00,        'ativo'),
               (12, 13,   29.90,   0.00,        'ativo'),
               (13, 14,   94.90,   0.00,  'reembolsado'),
               (14, 11,   79.90,   0.00,  'reembolsado'),
               (15, 16,  159.90,   0.00,  'reembolsado'),
               (16,  9,  169.90,  16.99,        'ativo'),
               (16, 16,  159.90,   0.00,        'ativo'),
               (17, 12,  129.00,   0.00,  'reembolsado'),
               (18, 12,  129.00,   0.00,        'ativo'),
               (19,  4,  199.00,  19.90,        'ativo'),
               (19, 18,  109.90,   0.00,        'ativo'),
               (20, 20,   64.90,   0.00,  'reembolsado'),
               (20, 19,   74.90,   0.00,  'reembolsado'),
               (21,  2,   89.90,   0.00,        'ativo'),
               (21,  8,   69.90,   0.00,        'ativo'),
               (22, 14,   94.90,   9.49,        'ativo'),
               (23, 11,   79.90,   0.00,        'ativo'),
               (23, 20,   64.90,   0.00,        'ativo'),
               (24, 14,   94.90,   0.00,        'ativo'),
               (25, 12,  129.00,   0.00,        'ativo'),
               (25, 16,  159.90,   0.00,        'ativo'),
               (26,  1,  149.90,   0.00,        'ativo'),
               (27,  5,  119.50,   0.00,        'ativo'),
               (28,  9,  169.90,   0.00,        'ativo'),
               (29, 16,  159.90,   0.00,        'ativo'),
               (30, 12,  129.00,   0.00,        'ativo'),
               (31,  3,  179.00,  26.85,        'ativo'),
               (32, 18,  109.90,   0.00,        'ativo'),
               (33, 15,   54.90,   0.00,        'ativo'),
               (33, 17,   39.90,   0.00,        'ativo');
        -- #endregion

     -- #=========================================================#

        -- #region PAGAMENTO
        INSERT INTO pagamento (id_compra, metodo_pagamento, valor_pago, status_pagamento, data_pagamento)
        VALUES (1,  'pix',             149.90,  'aprovado',    '2026-06-01 14:21:00'),
               (2,  'cartao_credito',  179.00,  'aprovado',    '2026-07-12 19:11:00'),
               (3,  'saldo_carteira',   71.92,  'aprovado',    '2026-08-05 20:00:30'),
               (4,  'cartao_credito',  199.00,  'aprovado',    '2026-09-14 16:46:00'),
               (5,  'boleto',          119.50,  'pendente',    '2026-11-10 11:31:00'),
               (6,  'cartao_debito',    59.90,  'estornado',   '2026-04-05 10:00:00'),
               (7,   'cartao_credito',  226.31,  'aprovado',   '2025-11-05 18:31:00'),
               (8,   'pix',             119.80,  'aprovado',   '2025-12-15 10:16:00'),
               (9,   'cartao_credito',  104.80,  'aprovado',   '2025-12-22 14:01:00'),
               (10,  'cartao_credito',  278.80,  'aprovado',   '2026-04-12 22:06:00'),
               (11,  'pix',             124.70,  'aprovado',   '2026-05-02 16:01:00'),
               (12,  'pix',              79.80,  'aprovado',   '2026-05-12 19:01:00'),
               (13,  'cartao_credito',   94.90,  'estornado',  '2026-06-24 09:00:00'),
               (14,  'cartao_credito',   79.90,  'estornado',  '2026-06-09 10:00:00'),
               (15,  'cartao_debito',   159.90,  'estornado',  '2026-07-14 10:30:00'),
               (16,  'cartao_credito',  312.81,  'aprovado',   '2026-08-01 21:01:00'),
               (17,  'pix',             129.00,  'estornado',  '2026-08-18 12:00:00'),
               (18,  'saldo_carteira',  129.00,  'aprovado',   '2026-08-20 22:31:00'),
               (19,  'cartao_credito',  289.00,  'aprovado',   '2026-09-20 18:01:00'),
               (20,  'pix',             139.80,  'estornado',  '2026-10-05 15:20:00'),
               (21,  'pix',             159.80,  'aprovado',   '2026-03-10 18:01:00'),
               (22,  'pix',              85.41,  'aprovado',   '2026-09-30 14:01:00'),
               (23,  'pix',             144.80,  'aprovado',   '2026-07-15 20:01:00'),
               (24,  'cartao_credito',   94.90,  'aprovado',   '2026-07-02 11:01:00'),
               (25,  'saldo_carteira',  288.90,  'aprovado',   '2026-09-05 23:00:30'),
               (26,  'boleto',          149.90,  'aprovado',   '2026-01-20 09:31:00'),
               (27,  'cartao_debito',   119.50,  'aprovado',   '2026-02-10 17:01:00'),
               (28,  'cartao_credito',  169.90,  'aprovado',   '2026-03-05 22:01:00'),
               (29,  'boleto',          159.90,  'pendente',   '2026-11-20 10:01:00'),
               (30,  'boleto',          129.00,  'pendente',   '2026-11-22 08:16:00'),
               (31,  'cartao_credito',  152.15,  'aprovado',   '2026-10-20 18:31:00'),
               (32,  'boleto',          109.90,  'aprovado',   '2026-10-16 09:00:00'),
               (33,  'pix',              94.80,  'aprovado',   '2026-04-15 15:01:00');
        -- #endregion

    -- #=========================================================#
        
        -- #region BIBLIOTECA
        INSERT INTO biblioteca (id_usuario, id_jogo, data_aquisicao, tempo_total_minutos, status_item, avaliacao_nota, avaliacao_comentario, data_avaliacao)
        VALUES (1,  1,  '2026-06-01 14:21:00',  420,  'ativa',           5,     'Excelente RPG de ação, trilha e combate muito bons.',          '2026-06-10 21:00:00'),
               (1,  3,  '2026-07-12 19:11:00',  210,  'ativa',           4,     'Boa estratégia, mas exige bastante paciência.',                '2026-07-20 22:10:00'),
               (2,  2,  '2026-08-05 20:00:30',  135,  'ativa',           5,     'Corridas rápidas e visuais muito marcantes.',                  '2026-08-09 19:40:00'),
               (3,  4,  '2026-09-14 16:46:00',   90,  'ativa',        NULL,      NULL,                                                                           NULL),
               (2,  6,  '2026-04-02 15:00:00',   25,  'reembolsada',  NULL,      NULL,                                                                           NULL),
               (7,  1,  '2025-11-05 18:31:00',  330,  'ativa',           4,     'Ótimo RPG, mundo vibrante e boa progressão.',                  '2025-11-15 20:00:00'), 
               (7,  2,  '2025-11-05 18:31:00',  135,  'ativa',           3,     'Corridas divertidas, mas a pista repete bastante.',            '2025-11-10 12:00:00'), 
               (9,  8,  '2025-12-15 10:16:00',  360,  'ativa',           5,     'Relaxante e muito bem feito, perfeito para o fim do dia.',     '2025-12-21 09:00:00'), 
               (9,  10, '2025-12-15 10:16:00',  120,  'ativa',           2,     'Bonito, mas as fases ficam repetitivas rápido.',               '2025-12-22 18:00:00'), 
               (4,  10, '2025-12-22 14:01:00',  180,  'inativa',         3,     'Jogo simpático, parei de jogar por falta de tempo.',           '2025-12-28 12:00:00'), 
               (4,  15, '2025-12-22 14:01:00',   65,  'inativa',      NULL,      NULL,                                                                           NULL),               
               (13, 9,  '2026-04-12 22:06:00',  390,  'ativa',           5,     'Narrativa intensa e combate brutal, recomendo para adultos.',  '2026-04-20 10:00:00'), 
               (13, 7,  '2026-04-12 22:06:00',  210,  'ativa',           4,     'Boas masmorras e chefes memoráveis.',                          '2026-04-24 11:30:00'), 
               (15, 13, '2026-05-02 16:01:00',  210,  'ativa',           5,     'Quebra-cabeças criativos, joguei com a família toda.',         '2026-05-10 09:00:00'), 
               (15, 15, '2026-05-02 16:01:00',  120,  'ativa',           3,     'Simples e agradável, mas poderia ter mais desafios.',          '2026-05-08 17:00:00'), 
               (15, 17, '2026-05-02 16:01:00',   40,  'ativa',        NULL,      NULL,                                                                           NULL),               
               (2,  10, '2026-05-12 19:01:00',  210,  'ativa',           4,     'Fases curtas e fofas, ótimo para relaxar.',                    '2026-05-17 18:00:00'), 
               (2,  13, '2026-05-12 19:01:00',   35,  'ativa',        NULL,      NULL,                                                                           NULL),               
               (8,  14, '2026-06-20 21:01:00',   45,  'reembolsada',  NULL,      NULL,                                                                           NULL),               
               (1,  11, '2026-06-06 13:01:00',   15,  'reembolsada',  NULL,      NULL,                                                                           NULL),               
               (11, 16, '2026-07-11 23:11:00',  110,  'reembolsada',  NULL,      NULL,                                                                           NULL),               
               (1,  9,  '2026-08-01 21:01:00',  110,  'ativa',           1,     'Violência exagerada e bugs frequentes, não gostei.',           '2026-08-03 10:00:00'), 
               (1,  16, '2026-08-01 21:01:00',  225,  'ativa',           2,     'Mira imprecisa e missões repetitivas.',                        '2026-08-07 21:00:00'), 
               (14, 12, '2026-08-15 20:21:00',   95,  'reembolsada',  NULL,      NULL,                                                                           NULL),               
               (7,  12, '2026-08-20 22:31:00',  360,  'ativa',           4,     'Atmosfera de terror muito bem construída.',                    '2026-08-27 12:00:00'), 
               (11, 4,  '2026-09-20 18:01:00',  210,  'ativa',           3,     'Combate bom, mas o ritmo é desigual.',                         '2026-09-24 09:00:00'), 
               (11, 18, '2026-09-20 18:01:00',  420,  'ativa',           4,     'Criaturas carismáticas e batalhas estratégicas.',              '2026-09-30 12:00:00'), 
               (12, 20, '2026-10-02 12:01:00',   40,  'reembolsada',  NULL,      NULL,                                                                           NULL),               
               (12, 19, '2026-10-02 12:01:00',   30,  'reembolsada',  NULL,      NULL,                                                                           NULL),               
               (14, 2,  '2026-03-10 18:01:00',    0,  'ativa',        NULL,      NULL,                                                                           NULL),               
               (14, 8,  '2026-03-10 18:01:00',  180,  'ativa',           4,     'Simulação de comércio viciante e bem equilibrada.',            '2026-03-15 10:00:00'), 
               (3,  14, '2026-09-30 14:01:00',  110,  'ativa',           1,     'Controles imprecisos e lutas desbalanceadas.',                 '2026-10-03 09:00:00'), 
               (5,  11, '2026-07-15 20:01:00',  360,  'ativa',           5,     'Cooperativo divertido, melhor ainda com amigos.',              '2026-07-21 20:00:00'), 
               (5,  20, '2026-07-15 20:01:00',  150,  'ativa',           5,     'Enigmas inteligentes e trilha sonora marcante.',               '2026-07-22 10:00:00'), 
               (9,  14, '2026-07-02 11:01:00',  150,  'ativa',           2,     'Esperava mais variedade de personagens.',                      '2026-07-06 18:00:00'), 
               (13, 12, '2026-09-05 23:00:30',  150,  'ativa',           3,     'Terror eficaz, mas termina rápido demais.',                    '2026-09-09 08:30:00'), 
               (13, 16, '2026-09-05 23:00:30',  120,  'ativa',        NULL,      NULL,                                                                           NULL),               
               (6,  1,  '2026-01-20 09:31:00',  420,  'inativa',         4,     'Conteúdo muito bom, joguei bastante.',                         '2026-02-05 21:00:00'), 
               (12, 5,  '2026-02-10 17:01:00',   60,  'inativa',         2,     'Interface confusa e curva de aprendizado alta.',               '2026-02-11 09:00:00'), 
               (10, 9,  '2026-03-05 22:01:00',   75,  'inativa',      NULL,      NULL,                                                                           NULL),               
               (5,  3,  '2026-10-20 18:31:00',  450,  'ativa',           4,     'Estratégia profunda, partidas longas e recompensadoras.',      '2026-10-27 10:00:00'), 
               (2,  18, '2026-10-16 09:00:00',   50,  'ativa',        NULL,      NULL,                                                                           NULL),               
               (8,  15, '2026-04-15 15:01:00',  135,  'ativa',           3,     'Gestão agradável, porém começa lento.',                        '2026-04-19 12:00:00'), 
               (8,  17, '2026-04-15 15:01:00',   50,  'ativa',           5,     'Bonito e muito acolhedor.',                                    '2026-04-20 10:00:00'); 
            -- #endregion

    -- #=========================================================#

        -- #region SESSAO_JOGO
        INSERT INTO sessao_jogo (id_biblioteca, data_inicio, data_fim, duracao_minutos)
        VALUES (1,   '2026-06-01 19:00:00',  '2026-06-01 21:00:00',   120),
               (1,   '2026-06-03 20:00:00',  '2026-06-03 22:30:00',   150),
               (1,   '2026-06-08 18:00:00',  '2026-06-08 20:30:00',   150),
               (2,   '2026-07-13 17:00:00',  '2026-07-13 18:30:00',    90),
               (2,   '2026-07-15 21:00:00',  '2026-07-15 23:00:00',   120),
               (3,   '2026-08-05 21:00:00',  '2026-08-05 22:15:00',    75),
               (3,   '2026-08-07 19:30:00',  '2026-08-07 20:30:00',    60),
               (4,   '2026-09-14 20:00:00',  '2026-09-14 21:30:00',    90),
               (5,   '2026-04-02 16:00:00',  '2026-04-02 16:25:00',    25),
               (3,   '2026-08-10 15:00:00',                   NULL,  NULL),
               (6,   '2025-11-05 20:00:00',  '2025-11-05 22:00:00',   120),
               (6,   '2025-11-08 15:00:00',  '2025-11-08 17:30:00',   150),
               (6,   '2025-11-12 21:00:00',  '2025-11-12 22:00:00',    60),
               (7,   '2025-11-06 19:00:00',  '2025-11-06 19:45:00',    45),
               (7,   '2025-11-09 18:00:00',  '2025-11-09 19:30:00',    90),
               (8,   '2025-12-15 14:00:00',  '2025-12-15 15:30:00',    90),
               (8,   '2025-12-18 20:00:00',  '2025-12-18 22:00:00',   120),
               (8,   '2025-12-20 16:00:00',  '2025-12-20 18:30:00',   150),
               (9,   '2025-12-16 21:00:00',  '2025-12-16 21:50:00',    50),
               (9,   '2025-12-19 19:00:00',  '2025-12-19 20:10:00',    70),
               (10,  '2025-12-22 16:00:00',  '2025-12-22 17:40:00',   100),
               (10,  '2025-12-27 15:00:00',  '2025-12-27 16:20:00',    80),
               (11,  '2025-12-23 20:00:00',  '2025-12-23 21:05:00',    65),
               (12,  '2026-04-13 21:00:00',  '2026-04-13 23:00:00',   120),
               (12,  '2026-04-15 22:00:00',  '2026-04-16 00:30:00',   150),
               (12,  '2026-04-18 20:00:00',  '2026-04-18 22:00:00',   120),
               (13,  '2026-04-19 14:00:00',  '2026-04-19 16:00:00',   120),
               (13,  '2026-04-22 21:00:00',  '2026-04-22 22:30:00',    90),
               (14,  '2026-05-02 17:00:00',  '2026-05-02 18:00:00',    60),
               (14,  '2026-05-03 15:00:00',  '2026-05-03 16:30:00',    90),
               (14,  '2026-05-09 10:00:00',  '2026-05-09 11:00:00',    60),
               (14,  '2026-11-26 13:00:00',                   NULL,  NULL),
               (15,  '2026-05-04 16:00:00',  '2026-05-04 16:45:00',    45),
               (15,  '2026-05-06 17:00:00',  '2026-05-06 18:15:00',    75),
               (16,  '2026-05-05 18:00:00',  '2026-05-05 18:40:00',    40),
               (17,  '2026-05-12 20:00:00',  '2026-05-12 21:00:00',    60),
               (17,  '2026-05-14 21:00:00',  '2026-05-14 22:00:00',    60),
               (17,  '2026-05-16 15:00:00',  '2026-05-16 16:30:00',    90),
               (18,  '2026-05-13 20:00:00',  '2026-05-13 20:35:00',    35),
               (19,  '2026-06-20 21:30:00',  '2026-06-20 22:15:00',    45),
               (20,  '2026-06-06 13:30:00',  '2026-06-06 13:45:00',    15),
               (21,  '2026-07-12 10:00:00',  '2026-07-12 11:00:00',    60),
               (21,  '2026-07-12 18:00:00',  '2026-07-12 18:50:00',    50),
               (22,  '2026-08-01 22:00:00',  '2026-08-01 23:00:00',    60),
               (22,  '2026-08-02 20:00:00',  '2026-08-02 20:50:00',    50),
               (23,  '2026-08-02 14:00:00',  '2026-08-02 15:30:00',    90),
               (23,  '2026-08-04 21:00:00',  '2026-08-04 22:00:00',    60),
               (23,  '2026-08-06 19:00:00',  '2026-08-06 20:15:00',    75),
               (24,  '2026-08-15 21:00:00',  '2026-08-15 21:55:00',    55),
               (24,  '2026-08-16 10:00:00',  '2026-08-16 10:40:00',    40),
               (25,  '2026-08-21 21:00:00',  '2026-08-21 23:00:00',   120),
               (25,  '2026-08-23 20:00:00',  '2026-08-23 22:30:00',   150),
               (25,  '2026-08-26 22:00:00',  '2026-08-26 23:30:00',    90),
               (25,  '2026-11-26 09:30:00',                   NULL,  NULL),
               (26,  '2026-09-20 20:00:00',  '2026-09-20 22:00:00',   120),
               (26,  '2026-09-22 21:00:00',  '2026-09-22 22:30:00',    90),
               (27,  '2026-09-21 19:00:00',  '2026-09-21 21:30:00',   150),
               (27,  '2026-09-25 18:00:00',  '2026-09-25 20:00:00',   120),
               (27,  '2026-09-28 20:00:00',  '2026-09-28 22:30:00',   150),
               (28,  '2026-10-02 14:00:00',  '2026-10-02 14:40:00',    40),
               (29,  '2026-10-03 15:00:00',  '2026-10-03 15:30:00',    30),
               (31,  '2026-03-11 20:00:00',  '2026-03-11 21:00:00',    60),
               (31,  '2026-03-14 14:00:00',  '2026-03-14 16:00:00',   120),
               (32,  '2026-09-30 16:00:00',  '2026-09-30 17:00:00',    60),
               (32,  '2026-10-02 21:00:00',  '2026-10-02 21:50:00',    50),
               (33,  '2026-07-15 21:00:00',  '2026-07-15 23:00:00',   120),
               (33,  '2026-07-18 16:00:00',  '2026-07-18 18:30:00',   150),
               (33,  '2026-07-20 19:00:00',  '2026-07-20 20:30:00',    90),
               (34,  '2026-07-16 20:00:00',  '2026-07-16 21:30:00',    90),
               (34,  '2026-07-19 15:00:00',  '2026-07-19 16:00:00',    60),
               (35,  '2026-07-02 15:00:00',  '2026-07-02 16:00:00',    60),
               (35,  '2026-07-05 14:00:00',  '2026-07-05 15:30:00',    90),
               (36,  '2026-09-06 22:00:00',  '2026-09-06 23:30:00',    90),
               (36,  '2026-09-08 22:00:00',  '2026-09-08 23:00:00',    60),
               (37,  '2026-09-07 20:00:00',  '2026-09-07 22:00:00',   120),
               (37,  '2026-11-26 10:15:00',                   NULL,  NULL),
               (38,  '2026-01-20 20:00:00',  '2026-01-20 22:00:00',   120),
               (38,  '2026-01-24 15:00:00',  '2026-01-24 17:30:00',   150),
               (38,  '2026-02-01 18:00:00',  '2026-02-01 20:30:00',   150),
               (39,  '2026-02-10 19:00:00',  '2026-02-10 20:00:00',    60),
               (40,  '2026-03-06 21:00:00',  '2026-03-06 22:15:00',    75),
               (41,  '2026-10-20 20:00:00',  '2026-10-20 22:30:00',   150),
               (41,  '2026-10-23 19:00:00',  '2026-10-23 21:00:00',   120),
               (41,  '2026-10-25 14:00:00',  '2026-10-25 17:00:00',   180),
               (42,  '2026-10-17 15:00:00',  '2026-10-17 15:50:00',    50),
               (42,  '2026-11-26 08:45:00',                   NULL,  NULL),
               (43,  '2026-04-16 16:00:00',  '2026-04-16 17:00:00',    60),
               (43,  '2026-04-18 14:00:00',  '2026-04-18 15:15:00',    75),
               (44,  '2026-04-17 20:00:00',  '2026-04-17 20:50:00',    50);
        -- #endregion
    -- #endregion 

    -- #=========================================================#