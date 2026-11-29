BEGIN;

TRUNCATE evento, produto, associado, configuracao_anuidade RESTART IDENTITY CASCADE;

DO $$
DECLARE
    evento_undoukai BIGINT;
    evento_karaoke BIGINT;
    evento_reuniao BIGINT;
    evento_bingo BIGINT;
    evento_yakibingo BIGINT;
    evento_sp_norte BIGINT;

    tipo_venda INTEGER;
    tipo_reabastecimento INTEGER;
    tipo_doacao INTEGER;
    tipo_consumo_interno INTEGER;

    estoque_suco BIGINT;
    estoque_refri BIGINT;
    estoque_heineken BIGINT;

    venda_und_1 BIGINT;
    venda_und_2 BIGINT;
    venda_und_3 BIGINT;
    venda_und_4 BIGINT;
    venda_und_5 BIGINT;
    venda_und_6 BIGINT;
    venda_und_7 BIGINT;
    venda_und_8 BIGINT;
    venda_kara_1 BIGINT;
    venda_kara_2 BIGINT;
    venda_kara_3 BIGINT;
    venda_bingo_1 BIGINT;
    venda_bingo_2 BIGINT;
    venda_bingo_3 BIGINT;
    venda_yaki_1 BIGINT;
    venda_yaki_2 BIGINT;
    venda_yaki_3 BIGINT;

    item_suco_und_1 BIGINT;
    item_refri_und_2 BIGINT;
    item_suco_und_3 BIGINT;
    item_refri_und_4 BIGINT;
    item_suco_und_5 BIGINT;
    item_refri_und_6 BIGINT;
    item_suco_und_7 BIGINT;
    item_refri_und_8 BIGINT;
    item_heineken_kara_1 BIGINT;
    item_suco_kara_2 BIGINT;
    item_suco_kara_3 BIGINT;
    item_refri_bingo_1 BIGINT;
    item_refri_bingo_3 BIGINT;

    pagamento_und_fiado_aberto BIGINT;
    pagamento_und_fiado_quitado BIGINT;
    fiado_und_quitado BIGINT;
    pagamento_kara_fiado BIGINT;
    fiado_kara_quitado BIGINT;

    configuracao_2025 INTEGER;
    configuracao_2026 INTEGER;

    maria BIGINT;
    pedro BIGINT;
    joao BIGINT;
    ana BIGINT;
    carla BIGINT;
    luiza BIGINT;
    marcos BIGINT;

    anu_maria_2025 BIGINT;
    anu_joao_2025 BIGINT;
    anu_carla_2025 BIGINT;
    anu_maria_2026 BIGINT;
    anu_pedro_2026 BIGINT;
    anu_joao_2026 BIGINT;
    anu_ana_2026 BIGINT;
    anu_carla_2026 BIGINT;
    anu_luiza_2026 BIGINT;
    anu_marcos_2026 BIGINT;
BEGIN
    SELECT id INTO tipo_venda FROM tipo_movimentacao WHERE codigo = 'VENDA';
    SELECT id INTO tipo_reabastecimento FROM tipo_movimentacao WHERE codigo = 'REABASTECIMENTO';
    SELECT id INTO tipo_doacao FROM tipo_movimentacao WHERE codigo = 'DOACAO';
    SELECT id INTO tipo_consumo_interno FROM tipo_movimentacao WHERE codigo = 'CONSUMO_INTERNO';

    INSERT INTO evento (status_id, nome, tipo_evento, observacoes, inicio_previsto_em, encerramento_previsto_em, iniciado_em)
    VALUES (
        2,
        'Undoukai',
        'EVENTO',
        'Evento em andamento com dados ricos para vendas, caixa e dashboard.',
        TIMESTAMPTZ '2026-12-01 19:00:00-03',
        TIMESTAMPTZ '2026-12-01 22:00:00-03',
        TIMESTAMPTZ '2026-12-01 19:00:00-03'
    )
    RETURNING id INTO evento_undoukai;

    INSERT INTO evento (status_id, nome, tipo_evento, observacoes, inicio_previsto_em, encerramento_previsto_em, iniciado_em, encerrado_em)
    VALUES (
        3,
        'Karaokê',
        'EVENTO',
        'Evento encerrado para testar relatório detalhado e caixa.',
        TIMESTAMPTZ '2026-11-08 18:00:00-03',
        TIMESTAMPTZ '2026-11-08 23:00:00-03',
        TIMESTAMPTZ '2026-11-08 18:00:00-03',
        TIMESTAMPTZ '2026-11-08 23:00:00-03'
    )
    RETURNING id INTO evento_karaoke;

    INSERT INTO evento (status_id, nome, tipo_evento, observacoes, inicio_previsto_em, encerramento_previsto_em, iniciado_em, encerrado_em)
    VALUES (
        3,
        'Reunião',
        'REUNIAO',
        'Reunião encerrada com consumo interno e doações.',
        TIMESTAMPTZ '2026-10-18 19:30:00-03',
        TIMESTAMPTZ '2026-10-18 21:00:00-03',
        TIMESTAMPTZ '2026-10-18 19:30:00-03',
        TIMESTAMPTZ '2026-10-18 21:00:00-03'
    )
    RETURNING id INTO evento_reuniao;

    INSERT INTO evento (status_id, nome, tipo_evento, observacoes, inicio_previsto_em, encerramento_previsto_em, iniciado_em, encerrado_em)
    VALUES (
        3,
        'Bingo',
        'EVENTO',
        'Bingo com menu variado, doações e custos adicionais.',
        TIMESTAMPTZ '2026-09-27 18:00:00-03',
        TIMESTAMPTZ '2026-09-27 22:30:00-03',
        TIMESTAMPTZ '2026-09-27 18:00:00-03',
        TIMESTAMPTZ '2026-09-27 22:30:00-03'
    )
    RETURNING id INTO evento_bingo;

    INSERT INTO evento (status_id, nome, tipo_evento, observacoes, inicio_previsto_em, encerramento_previsto_em, iniciado_em, encerrado_em)
    VALUES (
        3,
        'Yakibingo',
        'EVENTO',
        'Evento encerrado para testar relatórios financeiros e de produtos.',
        TIMESTAMPTZ '2026-08-23 18:30:00-03',
        TIMESTAMPTZ '2026-08-23 22:30:00-03',
        TIMESTAMPTZ '2026-08-23 18:30:00-03',
        TIMESTAMPTZ '2026-08-23 22:30:00-03'
    )
    RETURNING id INTO evento_yakibingo;

    INSERT INTO evento (status_id, nome, tipo_evento, observacoes, inicio_previsto_em, encerramento_previsto_em)
    VALUES (
        1,
        'SP Norte',
        'EVENTO',
        'Evento futuro para testar cadastro e cardápio.',
        TIMESTAMPTZ '2026-12-20 18:00:00-03',
        TIMESTAMPTZ '2026-12-20 22:00:00-03'
    )
    RETURNING id INTO evento_sp_norte;

    INSERT INTO produto (categoria_id, nome, descricao, quantidade_atual, estoque_minimo, ativo)
    VALUES
        (2, 'Oniguiri', 'Porção de arroz temperado.', 36, 12, TRUE),
        (2, 'Dorayaki', 'Panqueca doce recheada.', 28, 10, TRUE),
        (2, 'Bolo', 'Bolo caseiro em fatias.', 14, 6, TRUE),
        (1, 'Suco', 'Suco natural copo 300ml.', 30, 12, TRUE),
        (1, 'Refri', 'Refrigerante lata 350ml.', 9, 12, TRUE),
        (1, 'Heineken', 'Cerveja lata 350ml.', 7, 8, TRUE),
        (2, 'Espetinho de frango', 'Espetinho de frango assado.', 26, 10, TRUE),
        (2, 'Espetinho de carne', 'Espetinho de carne assada.', 22, 10, TRUE),
        (2, 'Espetinho de linguiça', 'Espetinho de linguiça assada.', 18, 8, TRUE),
        (2, 'Bentou', 'Marmita bentou com arroz e acompanhamentos.', 15, 8, TRUE),
        (2, 'Pastel', 'Pastel frito na hora.', 11, 6, TRUE),
        (2, 'Tempurá', 'Porção de tempurá.', 5, 8, TRUE);

    INSERT INTO estoque (produto_id, quantidade_inicial, quantidade_atual, custo_unitario, custo_total)
    SELECT p.id, v.quantidade_inicial, v.quantidade_atual, v.custo_unitario, (v.quantidade_inicial * v.custo_unitario)
    FROM (
        VALUES
            ('Oniguiri', 56, 36, 3.20::DECIMAL(10,2)),
            ('Dorayaki', 48, 28, 2.80::DECIMAL(10,2)),
            ('Bolo', 30, 14, 4.10::DECIMAL(10,2)),
            ('Suco', 50, 30, 1.60::DECIMAL(10,2)),
            ('Refri', 29, 9, 2.10::DECIMAL(10,2)),
            ('Heineken', 21, 7, 4.80::DECIMAL(10,2)),
            ('Espetinho de frango', 40, 26, 7.20::DECIMAL(10,2)),
            ('Espetinho de carne', 34, 22, 7.80::DECIMAL(10,2)),
            ('Espetinho de linguiça', 28, 18, 7.50::DECIMAL(10,2)),
            ('Bentou', 27, 15, 11.00::DECIMAL(10,2)),
            ('Pastel', 25, 11, 4.00::DECIMAL(10,2)),
            ('Tempurá', 23, 5, 5.50::DECIMAL(10,2))
    ) AS v(nome, quantidade_inicial, quantidade_atual, custo_unitario)
    JOIN produto p ON p.nome = v.nome;

    SELECT e.id INTO estoque_suco FROM estoque e JOIN produto p ON p.id = e.produto_id WHERE p.nome = 'Suco';
    SELECT e.id INTO estoque_refri FROM estoque e JOIN produto p ON p.id = e.produto_id WHERE p.nome = 'Refri';
    SELECT e.id INTO estoque_heineken FROM estoque e JOIN produto p ON p.id = e.produto_id WHERE p.nome = 'Heineken';

    INSERT INTO produto_evento (produto_id, evento_id, origem, preco_venda, quantidade_prevista, nome, descricao, categoria)
    SELECT p.id, e.id, 'ESTOQUE', v.preco_venda, v.quantidade_prevista, v.nome, v.descricao, v.categoria
    FROM (
        VALUES
            ('Undoukai', 'Suco', 6.00::DECIMAL(10,2), 40, 'Suco', 'Suco natural gelado.', 'BEBIDA'),
            ('Undoukai', 'Refri', 7.50::DECIMAL(10,2), 35, 'Refri', 'Refrigerante gelado.', 'BEBIDA'),
            ('Karaokê', 'Heineken', 15.00::DECIMAL(10,2), 20, 'Heineken', 'Cerveja gelada.', 'BEBIDA'),
            ('Karaokê', 'Suco', 6.00::DECIMAL(10,2), 25, 'Suco', 'Suco natural gelado.', 'BEBIDA'),
            ('Karaokê', 'Refri', 7.50::DECIMAL(10,2), 20, 'Refri', 'Refrigerante gelado.', 'BEBIDA'),
            ('Reunião', 'Suco', 6.00::DECIMAL(10,2), 12, 'Suco', 'Suco para coffee break.', 'BEBIDA'),
            ('Bingo', 'Refri', 7.50::DECIMAL(10,2), 22, 'Refri', 'Refrigerante gelado.', 'BEBIDA'),
            ('SP Norte', 'Suco', 6.50::DECIMAL(10,2), 18, 'Suco', 'Cardápio do evento futuro.', 'BEBIDA'),
            ('SP Norte', 'Heineken', 15.50::DECIMAL(10,2), 12, 'Heineken', 'Cardápio do evento futuro.', 'BEBIDA')
    ) AS v(evento_nome, produto_nome, preco_venda, quantidade_prevista, nome, descricao, categoria)
    JOIN evento e ON e.nome = v.evento_nome
    JOIN produto p ON p.nome = v.produto_nome;

    INSERT INTO produto_evento (evento_id, origem, preco_venda, custo_total_ingredientes, nome, descricao, categoria)
    SELECT e.id, 'PRODUZIDO', v.preco_venda, v.custo_total_ingredientes, v.nome, v.descricao, v.categoria
    FROM (
        VALUES
            ('Undoukai', 12.00::DECIMAL(10,2), 4.20::DECIMAL(10,2), 'Oniguiri', 'Arroz temperado servido em porção individual.', 'COMIDA'),
            ('Undoukai', 10.00::DECIMAL(10,2), 3.10::DECIMAL(10,2), 'Dorayaki', 'Panqueca doce recheada.', 'COMIDA'),
            ('Undoukai', 14.00::DECIMAL(10,2), 5.60::DECIMAL(10,2), 'Tempurá', 'Porção de tempurá crocante.', 'COMIDA'),
            ('Undoukai', 28.00::DECIMAL(10,2), 11.50::DECIMAL(10,2), 'Bentou', 'Marmita bentou completa.', 'COMIDA'),

            ('Karaokê', 9.00::DECIMAL(10,2), 4.00::DECIMAL(10,2), 'Bolo', 'Bolo caseiro em fatias.', 'COMIDA'),
            ('Karaokê', 10.00::DECIMAL(10,2), 3.00::DECIMAL(10,2), 'Dorayaki', 'Panqueca doce recheada.', 'COMIDA'),

            ('Reunião', 9.00::DECIMAL(10,2), 4.00::DECIMAL(10,2), 'Bolo', 'Bolo para a reunião.', 'COMIDA'),
            ('Reunião', 10.00::DECIMAL(10,2), 3.00::DECIMAL(10,2), 'Dorayaki', 'Sobremesa para a reunião.', 'COMIDA'),

            ('Bingo', 8.00::DECIMAL(10,2), 3.20::DECIMAL(10,2), 'Pastel', 'Pastel frito na hora.', 'COMIDA'),
            ('Bingo', 14.00::DECIMAL(10,2), 5.70::DECIMAL(10,2), 'Tempurá', 'Porção de tempurá.', 'COMIDA'),
            ('Bingo', 12.00::DECIMAL(10,2), 4.20::DECIMAL(10,2), 'Oniguiri', 'Oniguiri simples.', 'COMIDA'),

            ('Yakibingo', 18.00::DECIMAL(10,2), 8.50::DECIMAL(10,2), 'Espetinho de frango', 'Espetinho de frango assado.', 'COMIDA'),
            ('Yakibingo', 20.00::DECIMAL(10,2), 9.10::DECIMAL(10,2), 'Espetinho de carne', 'Espetinho de carne assada.', 'COMIDA'),
            ('Yakibingo', 19.00::DECIMAL(10,2), 8.90::DECIMAL(10,2), 'Espetinho de linguiça', 'Espetinho de linguiça assada.', 'COMIDA'),
            ('Yakibingo', 28.00::DECIMAL(10,2), 11.80::DECIMAL(10,2), 'Bentou', 'Bentou caprichado.', 'COMIDA'),

            ('SP Norte', 12.00::DECIMAL(10,2), 4.10::DECIMAL(10,2), 'Oniguiri', 'Cardápio do evento futuro.', 'COMIDA'),
            ('SP Norte', 10.00::DECIMAL(10,2), 3.00::DECIMAL(10,2), 'Dorayaki', 'Cardápio do evento futuro.', 'COMIDA')
    ) AS v(evento_nome, preco_venda, custo_total_ingredientes, nome, descricao, categoria)
    JOIN evento e ON e.nome = v.evento_nome;

    INSERT INTO custo_evento (evento_id, nome, descricao, valor)
    VALUES
        (evento_undoukai, 'Aluguel do espaço', 'Cobertura, mesas e cadeiras.', 250.00),
        (evento_undoukai, 'Som e apoio', 'Estrutura simples de som.', 120.00),
        (evento_karaoke, 'Som', 'Microfone e caixa de som.', 90.00),
        (evento_karaoke, 'Limpeza', 'Materiais de limpeza e apoio.', 40.00),
        (evento_bingo, 'Prêmios', 'Brindes para as rodadas de bingo.', 180.00),
        (evento_yakibingo, 'Carvão', 'Carvão e insumos do yakibingo.', 85.00),
        (evento_yakibingo, 'Grelhas', 'Uso de grelhas e utensílios.', 110.00),
        (evento_reuniao, 'Coffee break', 'Lanche simples da reunião.', 60.00),
        (evento_sp_norte, 'Reserva do espaço', 'Entrada e reserva do local.', 160.00),
        (evento_sp_norte, 'Materiais', 'Materiais e decoração.', 80.00);

    INSERT INTO doacao (evento_id, produto_id, tipo, nome, quantidade, valor, forma_pagamento, doador, valor_ficha)
    VALUES
        (evento_undoukai, (SELECT id FROM produto WHERE nome = 'Suco'), 'REABASTECIMENTO', 'Suco', 20, NULL, NULL, 'Família Sato', 12.00),
        (evento_undoukai, NULL, 'DINHEIRO', NULL, NULL, 65.00, 'PIX', 'Torcida São Jorge', 0.00),
        (evento_karaoke, (SELECT id FROM produto WHERE nome = 'Refri'), 'REABASTECIMENTO', 'Refri', 12, NULL, NULL, 'Associação amiga', 8.00),
        (evento_karaoke, NULL, 'DINHEIRO', NULL, NULL, 40.00, 'DINHEIRO', 'Grupo vocal', 0.00),
        (evento_bingo, (SELECT id FROM produto WHERE nome = 'Refri'), 'REABASTECIMENTO', 'Refri', 24, NULL, NULL, 'Patrocinador local', 10.00),
        (evento_bingo, NULL, 'DINHEIRO', NULL, NULL, 30.00, 'PIX', 'Comunidade', 0.00),
        (evento_reuniao, (SELECT id FROM produto WHERE nome = 'Suco'), 'REABASTECIMENTO', 'Suco', 18, NULL, NULL, 'Voluntários', 6.00);

    INSERT INTO movimentacao_estoque (estoque_id, tipo_movimentacao_id, evento_id, doacao_id, quantidade, custo_unitario, custo_total, observacoes)
    VALUES
        (estoque_suco, tipo_doacao, evento_undoukai, (SELECT id FROM doacao WHERE evento_id = evento_undoukai AND tipo = 'REABASTECIMENTO' AND nome = 'Suco' LIMIT 1), 20, 0.00, 0.00, 'Doação de suco para o evento'),
        (estoque_refri, tipo_reabastecimento, evento_undoukai, NULL, 12, 2.15, 25.80, 'Compra de refrigerante para reforço do estoque'),
        (estoque_refri, tipo_doacao, evento_karaoke, (SELECT id FROM doacao WHERE evento_id = evento_karaoke AND tipo = 'REABASTECIMENTO' AND nome = 'Refri' LIMIT 1), 12, 0.00, 0.00, 'Doação de refrigerante para o karaokê'),
        (estoque_suco, tipo_reabastecimento, evento_karaoke, NULL, 20, 1.70, 34.00, 'Compra de suco para o karaokê'),
        (estoque_heineken, tipo_reabastecimento, evento_karaoke, NULL, 12, 4.50, 54.00, 'Compra de cerveja para o karaokê'),
        (estoque_refri, tipo_doacao, evento_bingo, (SELECT id FROM doacao WHERE evento_id = evento_bingo AND tipo = 'REABASTECIMENTO' AND nome = 'Refri' LIMIT 1), 24, 0.00, 0.00, 'Doação para o bingo'),
        (estoque_refri, tipo_reabastecimento, evento_bingo, NULL, 15, 2.05, 30.75, 'Compra de refrigerante para o bingo'),
        (estoque_suco, tipo_doacao, evento_reuniao, (SELECT id FROM doacao WHERE evento_id = evento_reuniao AND tipo = 'REABASTECIMENTO' AND nome = 'Suco' LIMIT 1), 18, 0.00, 0.00, 'Doação para a reunião'),
        (estoque_suco, tipo_reabastecimento, evento_reuniao, NULL, 10, 1.60, 16.00, 'Reabastecimento para a reunião'),
        (estoque_suco, tipo_consumo_interno, evento_reuniao, NULL, -6, 1.60, 9.60, 'Consumo interno na reunião'),
        (estoque_heineken, tipo_reabastecimento, evento_yakibingo, NULL, 10, 4.60, 46.00, 'Compra de cerveja para o yakibingo');

    INSERT INTO venda (evento_id, desconto, preco_total)
    VALUES (evento_undoukai, 0.00, 48.00)
    RETURNING id INTO venda_und_1;

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_und_1, (SELECT id FROM produto_evento WHERE evento_id = evento_undoukai AND nome = 'Oniguiri'), 3, 12.00, 0.00);

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_und_1, (SELECT id FROM produto_evento WHERE evento_id = evento_undoukai AND nome = 'Suco'), 2, 6.00, 0.00)
    RETURNING id INTO item_suco_und_1;

    INSERT INTO movimentacao_estoque (estoque_id, tipo_movimentacao_id, evento_id, item_venda_id, quantidade, custo_unitario, custo_total, observacoes)
    VALUES (estoque_suco, tipo_venda, evento_undoukai, item_suco_und_1, -2, 1.60, 3.20, 'Venda de suco no Undoukai');

    INSERT INTO venda (evento_id, desconto, preco_total)
    VALUES (evento_undoukai, 0.50, 50.00)
    RETURNING id INTO venda_und_2;

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_und_2, (SELECT id FROM produto_evento WHERE evento_id = evento_undoukai AND nome = 'Bentou'), 1, 28.00, 0.50);

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_und_2, (SELECT id FROM produto_evento WHERE evento_id = evento_undoukai AND nome = 'Refri'), 3, 7.50, 0.00)
    RETURNING id INTO item_refri_und_2;

    INSERT INTO movimentacao_estoque (estoque_id, tipo_movimentacao_id, evento_id, item_venda_id, quantidade, custo_unitario, custo_total, observacoes)
    VALUES (estoque_refri, tipo_venda, evento_undoukai, item_refri_und_2, -3, 2.10, 6.30, 'Venda de refri no Undoukai');

    INSERT INTO venda (evento_id, desconto, preco_total)
    VALUES (evento_karaoke, 0.00, 48.00)
    RETURNING id INTO venda_kara_1;

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_kara_1, (SELECT id FROM produto_evento WHERE evento_id = evento_karaoke AND nome = 'Bolo'), 2, 9.00, 0.00);

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_kara_1, (SELECT id FROM produto_evento WHERE evento_id = evento_karaoke AND nome = 'Heineken'), 2, 15.00, 0.00)
    RETURNING id INTO item_heineken_kara_1;

    INSERT INTO movimentacao_estoque (estoque_id, tipo_movimentacao_id, evento_id, item_venda_id, quantidade, custo_unitario, custo_total, observacoes)
    VALUES (estoque_heineken, tipo_venda, evento_karaoke, item_heineken_kara_1, -2, 4.80, 9.60, 'Venda de Heineken no Karaokê');

    INSERT INTO venda (evento_id, desconto, preco_total)
    VALUES (evento_karaoke, 0.00, 54.00)
    RETURNING id INTO venda_kara_2;

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_kara_2, (SELECT id FROM produto_evento WHERE evento_id = evento_karaoke AND nome = 'Dorayaki'), 3, 10.00, 0.00);

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_kara_2, (SELECT id FROM produto_evento WHERE evento_id = evento_karaoke AND nome = 'Suco'), 4, 6.00, 0.00)
    RETURNING id INTO item_suco_kara_2;

    INSERT INTO movimentacao_estoque (estoque_id, tipo_movimentacao_id, evento_id, item_venda_id, quantidade, custo_unitario, custo_total, observacoes)
    VALUES (estoque_suco, tipo_venda, evento_karaoke, item_suco_kara_2, -4, 1.60, 6.40, 'Venda de suco no Karaokê');

    INSERT INTO venda (evento_id, desconto, preco_total)
    VALUES (evento_bingo, 0.00, 54.50)
    RETURNING id INTO venda_bingo_1;

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_bingo_1, (SELECT id FROM produto_evento WHERE evento_id = evento_bingo AND nome = 'Pastel'), 4, 8.00, 0.00);

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_bingo_1, (SELECT id FROM produto_evento WHERE evento_id = evento_bingo AND nome = 'Refri'), 3, 7.50, 0.00)
    RETURNING id INTO item_refri_bingo_1;

    INSERT INTO movimentacao_estoque (estoque_id, tipo_movimentacao_id, evento_id, item_venda_id, quantidade, custo_unitario, custo_total, observacoes)
    VALUES (estoque_refri, tipo_venda, evento_bingo, item_refri_bingo_1, -3, 2.10, 6.30, 'Venda de refri no Bingo');

    INSERT INTO venda (evento_id, desconto, preco_total)
    VALUES (evento_bingo, 0.00, 40.00)
    RETURNING id INTO venda_bingo_2;

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_bingo_2, (SELECT id FROM produto_evento WHERE evento_id = evento_bingo AND nome = 'Tempurá'), 2, 14.00, 0.00);

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_bingo_2, (SELECT id FROM produto_evento WHERE evento_id = evento_bingo AND nome = 'Oniguiri'), 1, 12.00, 0.00);

    INSERT INTO venda (evento_id, desconto, preco_total)
    VALUES (evento_yakibingo, 0.00, 94.00)
    RETURNING id INTO venda_yaki_1;

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_yaki_1, (SELECT id FROM produto_evento WHERE evento_id = evento_yakibingo AND nome = 'Espetinho de frango'), 3, 18.00, 0.00);

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_yaki_1, (SELECT id FROM produto_evento WHERE evento_id = evento_yakibingo AND nome = 'Espetinho de carne'), 2, 20.00, 0.00);

    INSERT INTO venda (evento_id, desconto, preco_total)
    VALUES (evento_yakibingo, 0.00, 66.00)
    RETURNING id INTO venda_yaki_2;

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_yaki_2, (SELECT id FROM produto_evento WHERE evento_id = evento_yakibingo AND nome = 'Espetinho de linguiça'), 2, 19.00, 0.00);

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_yaki_2, (SELECT id FROM produto_evento WHERE evento_id = evento_yakibingo AND nome = 'Bentou'), 1, 28.00, 0.00);

    INSERT INTO venda (evento_id, desconto, preco_total)
    VALUES (evento_undoukai, 0.00, 42.00)
    RETURNING id INTO venda_und_3;

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_und_3, (SELECT id FROM produto_evento WHERE evento_id = evento_undoukai AND nome = 'Oniguiri'), 2, 12.00, 0.00);

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_und_3, (SELECT id FROM produto_evento WHERE evento_id = evento_undoukai AND nome = 'Suco'), 3, 6.00, 0.00)
    RETURNING id INTO item_suco_und_3;

    INSERT INTO movimentacao_estoque (estoque_id, tipo_movimentacao_id, evento_id, item_venda_id, quantidade, custo_unitario, custo_total, observacoes)
    VALUES (estoque_suco, tipo_venda, evento_undoukai, item_suco_und_3, -3, 1.60, 4.80, 'Venda de suco no Undoukai');

    INSERT INTO venda (evento_id, desconto, preco_total)
    VALUES (evento_undoukai, 0.00, 58.00)
    RETURNING id INTO venda_und_4;

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_und_4, (SELECT id FROM produto_evento WHERE evento_id = evento_undoukai AND nome = 'Bentou'), 1, 28.00, 0.00);

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_und_4, (SELECT id FROM produto_evento WHERE evento_id = evento_undoukai AND nome = 'Refri'), 4, 7.50, 0.00)
    RETURNING id INTO item_refri_und_4;

    INSERT INTO movimentacao_estoque (estoque_id, tipo_movimentacao_id, evento_id, item_venda_id, quantidade, custo_unitario, custo_total, observacoes)
    VALUES (estoque_refri, tipo_venda, evento_undoukai, item_refri_und_4, -4, 2.10, 8.40, 'Venda de refri no Undoukai');

    INSERT INTO venda (evento_id, desconto, preco_total)
    VALUES (evento_undoukai, 0.00, 54.00)
    RETURNING id INTO venda_und_5;

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_und_5, (SELECT id FROM produto_evento WHERE evento_id = evento_undoukai AND nome = 'Tempurá'), 2, 14.00, 0.00);

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_und_5, (SELECT id FROM produto_evento WHERE evento_id = evento_undoukai AND nome = 'Dorayaki'), 2, 10.00, 0.00);

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_und_5, (SELECT id FROM produto_evento WHERE evento_id = evento_undoukai AND nome = 'Suco'), 1, 6.00, 0.00)
    RETURNING id INTO item_suco_und_5;

    INSERT INTO movimentacao_estoque (estoque_id, tipo_movimentacao_id, evento_id, item_venda_id, quantidade, custo_unitario, custo_total, observacoes)
    VALUES (estoque_suco, tipo_venda, evento_undoukai, item_suco_und_5, -1, 1.60, 1.60, 'Venda de suco no Undoukai');

    INSERT INTO venda (evento_id, desconto, preco_total)
    VALUES (evento_undoukai, 0.00, 71.00)
    RETURNING id INTO venda_und_6;

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_und_6, (SELECT id FROM produto_evento WHERE evento_id = evento_undoukai AND nome = 'Bentou'), 2, 28.00, 0.00);

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_und_6, (SELECT id FROM produto_evento WHERE evento_id = evento_undoukai AND nome = 'Refri'), 2, 7.50, 0.00)
    RETURNING id INTO item_refri_und_6;

    INSERT INTO movimentacao_estoque (estoque_id, tipo_movimentacao_id, evento_id, item_venda_id, quantidade, custo_unitario, custo_total, observacoes)
    VALUES (estoque_refri, tipo_venda, evento_undoukai, item_refri_und_6, -2, 2.10, 4.20, 'Venda de refri no Undoukai');

    INSERT INTO venda (evento_id, desconto, preco_total)
    VALUES (evento_undoukai, 0.00, 48.00)
    RETURNING id INTO venda_und_7;

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_und_7, (SELECT id FROM produto_evento WHERE evento_id = evento_undoukai AND nome = 'Oniguiri'), 3, 12.00, 0.00);

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_und_7, (SELECT id FROM produto_evento WHERE evento_id = evento_undoukai AND nome = 'Suco'), 2, 6.00, 0.00)
    RETURNING id INTO item_suco_und_7;

    INSERT INTO movimentacao_estoque (estoque_id, tipo_movimentacao_id, evento_id, item_venda_id, quantidade, custo_unitario, custo_total, observacoes)
    VALUES (estoque_suco, tipo_venda, evento_undoukai, item_suco_und_7, -2, 1.60, 3.20, 'Venda de suco no Undoukai');

    INSERT INTO venda (evento_id, desconto, preco_total)
    VALUES (evento_undoukai, 0.00, 63.50)
    RETURNING id INTO venda_und_8;

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_und_8, (SELECT id FROM produto_evento WHERE evento_id = evento_undoukai AND nome = 'Tempurá'), 4, 14.00, 0.00);

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_und_8, (SELECT id FROM produto_evento WHERE evento_id = evento_undoukai AND nome = 'Refri'), 1, 7.50, 0.00)
    RETURNING id INTO item_refri_und_8;

    INSERT INTO movimentacao_estoque (estoque_id, tipo_movimentacao_id, evento_id, item_venda_id, quantidade, custo_unitario, custo_total, observacoes)
    VALUES (estoque_refri, tipo_venda, evento_undoukai, item_refri_und_8, -1, 2.10, 2.10, 'Venda de refri no Undoukai');

    INSERT INTO venda (evento_id, desconto, preco_total)
    VALUES (evento_karaoke, 0.00, 30.00)
    RETURNING id INTO venda_kara_3;

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_kara_3, (SELECT id FROM produto_evento WHERE evento_id = evento_karaoke AND nome = 'Bolo'), 2, 9.00, 0.00);

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_kara_3, (SELECT id FROM produto_evento WHERE evento_id = evento_karaoke AND nome = 'Suco'), 2, 6.00, 0.00)
    RETURNING id INTO item_suco_kara_3;

    INSERT INTO movimentacao_estoque (estoque_id, tipo_movimentacao_id, evento_id, item_venda_id, quantidade, custo_unitario, custo_total, observacoes)
    VALUES (estoque_suco, tipo_venda, evento_karaoke, item_suco_kara_3, -2, 1.60, 3.20, 'Venda de suco no Karaokê');

    INSERT INTO venda (evento_id, desconto, preco_total)
    VALUES (evento_bingo, 0.00, 39.00)
    RETURNING id INTO venda_bingo_3;

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_bingo_3, (SELECT id FROM produto_evento WHERE evento_id = evento_bingo AND nome = 'Oniguiri'), 2, 12.00, 0.00);

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_bingo_3, (SELECT id FROM produto_evento WHERE evento_id = evento_bingo AND nome = 'Refri'), 2, 7.50, 0.00)
    RETURNING id INTO item_refri_bingo_3;

    INSERT INTO movimentacao_estoque (estoque_id, tipo_movimentacao_id, evento_id, item_venda_id, quantidade, custo_unitario, custo_total, observacoes)
    VALUES (estoque_refri, tipo_venda, evento_bingo, item_refri_bingo_3, -2, 2.10, 4.20, 'Venda de refri no Bingo');

    INSERT INTO venda (evento_id, desconto, preco_total)
    VALUES (evento_yakibingo, 0.00, 94.00)
    RETURNING id INTO venda_yaki_3;

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_yaki_3, (SELECT id FROM produto_evento WHERE evento_id = evento_yakibingo AND nome = 'Bentou'), 2, 28.00, 0.00);

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_yaki_3, (SELECT id FROM produto_evento WHERE evento_id = evento_yakibingo AND nome = 'Espetinho de frango'), 1, 18.00, 0.00);

    INSERT INTO item_venda (venda_id, produto_evento_id, quantidade, preco_unitario, desconto_unitario)
    VALUES (venda_yaki_3, (SELECT id FROM produto_evento WHERE evento_id = evento_yakibingo AND nome = 'Espetinho de carne'), 1, 20.00, 0.00);

    UPDATE venda SET criado_em = TIMESTAMPTZ '2026-12-01 19:12:00-03', atualizado_em = TIMESTAMPTZ '2026-12-01 19:12:00-03' WHERE id = venda_und_1;
    UPDATE venda SET criado_em = TIMESTAMPTZ '2026-12-01 19:38:00-03', atualizado_em = TIMESTAMPTZ '2026-12-01 19:38:00-03' WHERE id = venda_und_2;
    UPDATE venda SET criado_em = TIMESTAMPTZ '2026-12-01 20:05:00-03', atualizado_em = TIMESTAMPTZ '2026-12-01 20:05:00-03' WHERE id = venda_und_3;
    UPDATE venda SET criado_em = TIMESTAMPTZ '2026-12-01 20:20:00-03', atualizado_em = TIMESTAMPTZ '2026-12-01 20:20:00-03' WHERE id = venda_und_4;
    UPDATE venda SET criado_em = TIMESTAMPTZ '2026-12-01 20:42:00-03', atualizado_em = TIMESTAMPTZ '2026-12-01 20:42:00-03' WHERE id = venda_und_5;
    UPDATE venda SET criado_em = TIMESTAMPTZ '2026-12-01 21:00:00-03', atualizado_em = TIMESTAMPTZ '2026-12-01 21:00:00-03' WHERE id = venda_und_6;
    UPDATE venda SET criado_em = TIMESTAMPTZ '2026-12-01 21:15:00-03', atualizado_em = TIMESTAMPTZ '2026-12-01 21:15:00-03' WHERE id = venda_und_7;
    UPDATE venda SET criado_em = TIMESTAMPTZ '2026-12-01 21:35:00-03', atualizado_em = TIMESTAMPTZ '2026-12-01 21:35:00-03' WHERE id = venda_und_8;

    UPDATE venda SET criado_em = TIMESTAMPTZ '2026-11-08 18:10:00-03', atualizado_em = TIMESTAMPTZ '2026-11-08 18:10:00-03' WHERE id = venda_kara_1;
    UPDATE venda SET criado_em = TIMESTAMPTZ '2026-11-08 19:10:00-03', atualizado_em = TIMESTAMPTZ '2026-11-08 19:10:00-03' WHERE id = venda_kara_2;
    UPDATE venda SET criado_em = TIMESTAMPTZ '2026-11-08 20:20:00-03', atualizado_em = TIMESTAMPTZ '2026-11-08 20:20:00-03' WHERE id = venda_kara_3;

    UPDATE venda SET criado_em = TIMESTAMPTZ '2026-09-27 18:20:00-03', atualizado_em = TIMESTAMPTZ '2026-09-27 18:20:00-03' WHERE id = venda_bingo_1;
    UPDATE venda SET criado_em = TIMESTAMPTZ '2026-09-27 19:30:00-03', atualizado_em = TIMESTAMPTZ '2026-09-27 19:30:00-03' WHERE id = venda_bingo_2;
    UPDATE venda SET criado_em = TIMESTAMPTZ '2026-09-27 20:10:00-03', atualizado_em = TIMESTAMPTZ '2026-09-27 20:10:00-03' WHERE id = venda_bingo_3;

    UPDATE venda SET criado_em = TIMESTAMPTZ '2026-08-23 18:40:00-03', atualizado_em = TIMESTAMPTZ '2026-08-23 18:40:00-03' WHERE id = venda_yaki_1;
    UPDATE venda SET criado_em = TIMESTAMPTZ '2026-08-23 19:30:00-03', atualizado_em = TIMESTAMPTZ '2026-08-23 19:30:00-03' WHERE id = venda_yaki_2;
    UPDATE venda SET criado_em = TIMESTAMPTZ '2026-08-23 20:20:00-03', atualizado_em = TIMESTAMPTZ '2026-08-23 20:20:00-03' WHERE id = venda_yaki_3;

    INSERT INTO pagamento_caixa (evento_id, tipo, valor, forma_pagamento)
    VALUES (evento_undoukai, 'VENDA_FICHA', 120.00, 'PIX');

    INSERT INTO pagamento_caixa (evento_id, tipo, valor, forma_pagamento)
    VALUES (evento_undoukai, 'VENDA_FICHA', 80.00, 'DINHEIRO');

    INSERT INTO pagamento_caixa (evento_id, tipo, valor, forma_pagamento)
    VALUES (evento_undoukai, 'VENDA_FICHA', 45.00, 'FIADO')
    RETURNING id INTO pagamento_und_fiado_aberto;

    INSERT INTO fiado (pagamento_caixa_id, nome_devedor, observacoes, valor, quitado)
    VALUES (pagamento_und_fiado_aberto, 'Mika Sato', 'Fichas em aberto para família no evento.', 45.00, FALSE);

    INSERT INTO pagamento_caixa (evento_id, tipo, valor, forma_pagamento)
    VALUES (evento_undoukai, 'VENDA_FICHA', 30.00, 'FIADO')
    RETURNING id INTO pagamento_und_fiado_quitado;

    INSERT INTO fiado (pagamento_caixa_id, nome_devedor, observacoes, valor, quitado)
    VALUES (pagamento_und_fiado_quitado, 'Carlos Lima', 'Fichas quitadas posteriormente.', 30.00, FALSE)
    RETURNING id INTO fiado_und_quitado;

    INSERT INTO pagamento_caixa (evento_id, fiado_id, tipo, valor, forma_pagamento)
    VALUES (evento_undoukai, fiado_und_quitado, 'QUITACAO_FIADO', 30.00, 'CREDITO');
    UPDATE fiado SET quitado = TRUE, quitado_em = CURRENT_TIMESTAMP - INTERVAL '30 minutes', forma_pagamento = 'CREDITO' WHERE id = fiado_und_quitado;

    INSERT INTO pagamento_caixa (evento_id, tipo, valor, forma_pagamento)
    VALUES (evento_undoukai, 'DEVOLUCAO_FICHA', 20.00, 'DINHEIRO');

    INSERT INTO pagamento_caixa (evento_id, tipo, valor, forma_pagamento)
    VALUES (evento_karaoke, 'VENDA_FICHA', 90.00, 'PIX');

    INSERT INTO pagamento_caixa (evento_id, tipo, valor, forma_pagamento)
    VALUES (evento_karaoke, 'VENDA_FICHA', 25.00, 'FIADO')
    RETURNING id INTO pagamento_kara_fiado;

    INSERT INTO fiado (pagamento_caixa_id, nome_devedor, observacoes, valor, quitado)
    VALUES (pagamento_kara_fiado, 'Yumi Tanaka', 'Quitação registrada no encerramento.', 25.00, FALSE)
    RETURNING id INTO fiado_kara_quitado;

    INSERT INTO pagamento_caixa (evento_id, fiado_id, tipo, valor, forma_pagamento)
    VALUES (evento_karaoke, fiado_kara_quitado, 'QUITACAO_FIADO', 25.00, 'DINHEIRO');
    UPDATE fiado SET quitado = TRUE, quitado_em = CURRENT_TIMESTAMP - INTERVAL '1 day', forma_pagamento = 'DINHEIRO' WHERE id = fiado_kara_quitado;

    INSERT INTO pagamento_caixa (evento_id, tipo, valor, forma_pagamento)
    VALUES (evento_bingo, 'VENDA_FICHA', 60.00, 'DEBITO');

    INSERT INTO pagamento_caixa (evento_id, tipo, valor, forma_pagamento)
    VALUES (evento_yakibingo, 'VENDA_FICHA', 55.00, 'PIX');

    INSERT INTO pagamento_caixa (evento_id, tipo, valor, forma_pagamento)
    VALUES (evento_yakibingo, 'VENDA_FICHA', 35.00, 'DINHEIRO');

    INSERT INTO pagamento_caixa (evento_id, tipo, valor, forma_pagamento)
    VALUES (evento_undoukai, 'VENDA_FICHA', 150.00, 'PIX');

    INSERT INTO pagamento_caixa (evento_id, tipo, valor, forma_pagamento)
    VALUES (evento_undoukai, 'VENDA_FICHA', 90.00, 'DINHEIRO');

    INSERT INTO pagamento_caixa (evento_id, tipo, valor, forma_pagamento)
    VALUES (evento_undoukai, 'DEVOLUCAO_FICHA', 15.00, 'DINHEIRO');

    INSERT INTO configuracao_anuidade (ano, valor)
    VALUES (2025, 150.00)
    RETURNING id INTO configuracao_2025;

    INSERT INTO configuracao_anuidade (ano, valor)
    VALUES (2026, 180.00)
    RETURNING id INTO configuracao_2026;

    INSERT INTO associado (nome, data_nascimento, tipo, titular_id, numero_contato)
    VALUES ('Maria Oliveira', '1982-04-10', 'TITULAR', NULL, '11911110001')
    RETURNING id INTO maria;

    INSERT INTO associado (nome, data_nascimento, tipo, titular_id, numero_contato)
    VALUES ('Pedro Oliveira', '2010-09-20', 'DEPENDENTE', maria, '11911110002')
    RETURNING id INTO pedro;

    INSERT INTO associado (nome, data_nascimento, tipo, titular_id, numero_contato)
    VALUES ('João Pereira', '1978-11-03', 'TITULAR', NULL, '11911110003')
    RETURNING id INTO joao;

    INSERT INTO associado (nome, data_nascimento, tipo, titular_id, numero_contato)
    VALUES ('Ana Pereira', '2012-06-15', 'DEPENDENTE', joao, '11911110004')
    RETURNING id INTO ana;

    INSERT INTO associado (nome, data_nascimento, tipo, titular_id, numero_contato)
    VALUES ('Carla Souza', '1990-01-25', 'TITULAR', NULL, '11911110005')
    RETURNING id INTO carla;

    INSERT INTO associado (nome, data_nascimento, tipo, titular_id, numero_contato)
    VALUES ('Luiza Souza', '2014-02-07', 'DEPENDENTE', carla, '11911110006')
    RETURNING id INTO luiza;

    INSERT INTO associado (nome, data_nascimento, tipo, titular_id, numero_contato)
    VALUES ('Marcos Lima', NULL, 'TITULAR', NULL, '11911110007')
    RETURNING id INTO marcos;

    INSERT INTO anuidade (associado_id, configuracao_anuidade_id, valor, status)
    VALUES (maria, configuracao_2025, 150.00, 'PAGO')
    RETURNING id INTO anu_maria_2025;

    INSERT INTO anuidade (associado_id, configuracao_anuidade_id, valor, status)
    VALUES (joao, configuracao_2025, 150.00, 'PENDENTE')
    RETURNING id INTO anu_joao_2025;

    INSERT INTO anuidade (associado_id, configuracao_anuidade_id, valor, status)
    VALUES (carla, configuracao_2025, 150.00, 'ISENTO')
    RETURNING id INTO anu_carla_2025;

    INSERT INTO anuidade (associado_id, configuracao_anuidade_id, valor, status)
    VALUES (maria, configuracao_2026, 180.00, 'PAGO')
    RETURNING id INTO anu_maria_2026;

    INSERT INTO anuidade (associado_id, configuracao_anuidade_id, valor, status)
    VALUES (pedro, configuracao_2026, 180.00, 'PENDENTE')
    RETURNING id INTO anu_pedro_2026;

    INSERT INTO anuidade (associado_id, configuracao_anuidade_id, valor, status)
    VALUES (joao, configuracao_2026, 180.00, 'PENDENTE')
    RETURNING id INTO anu_joao_2026;

    INSERT INTO anuidade (associado_id, configuracao_anuidade_id, valor, status)
    VALUES (ana, configuracao_2026, 180.00, 'ISENTO')
    RETURNING id INTO anu_ana_2026;

    INSERT INTO anuidade (associado_id, configuracao_anuidade_id, valor, status)
    VALUES (carla, configuracao_2026, 180.00, 'PENDENTE')
    RETURNING id INTO anu_carla_2026;

    INSERT INTO anuidade (associado_id, configuracao_anuidade_id, valor, status)
    VALUES (luiza, configuracao_2026, 180.00, 'PENDENTE')
    RETURNING id INTO anu_luiza_2026;

    INSERT INTO anuidade (associado_id, configuracao_anuidade_id, valor, status)
    VALUES (marcos, configuracao_2026, 180.00, 'PENDENTE')
    RETURNING id INTO anu_marcos_2026;

    INSERT INTO pagamento (anuidade_id, valor, criado_em, atualizado_em)
    VALUES (anu_maria_2025, 150.00, CURRENT_TIMESTAMP - INTERVAL '1 day', CURRENT_TIMESTAMP - INTERVAL '1 day');

    INSERT INTO pagamento (anuidade_id, valor, criado_em, atualizado_em)
    VALUES (anu_maria_2026, 100.00, CURRENT_TIMESTAMP - INTERVAL '2 hours', CURRENT_TIMESTAMP - INTERVAL '2 hours');

    INSERT INTO pagamento (anuidade_id, valor, criado_em, atualizado_em)
    VALUES (anu_maria_2026, 80.00, CURRENT_TIMESTAMP - INTERVAL '1 hour', CURRENT_TIMESTAMP - INTERVAL '1 hour');

    INSERT INTO pagamento (anuidade_id, valor, criado_em, atualizado_em)
    VALUES (anu_joao_2026, 60.00, CURRENT_TIMESTAMP - INTERVAL '30 minutes', CURRENT_TIMESTAMP - INTERVAL '30 minutes');
END $$;

COMMIT;
