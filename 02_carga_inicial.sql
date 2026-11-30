USE Pousada;

-- =====================================================================
-- E5: CARGA DE DADOS INICIAL (TEMA 06 - POUSADA)
-- =====================================================================

INSERT INTO BLOCO (codigo) VALUES
	('A'),
    ('B'),
    ('C');

INSERT INTO TIPO_QUARTO(nome_categoria, capacidade_maxima) VALUES
	('Standard', 2),
    ('Luxo', 3),
    ('Suíte Master', 4);
    
INSERT INTO TEMPORADA (classificacao) VALUES
	('Baixa'),
    ('Alta'),
    ('Feriado Prolongado');

INSERT INTO PRODUTO(nome, preco_atual) VALUES
	('Água mineral sem gás 500ml', 6.00),
    ('Água mineral com gás 500ml', 7.00),
    ('Refrigerante lata 350ml', 8.50),
    ('Suco natural garrafa 300ml', 10.00),
    ('Cerveja lata 350ml', 11.00),
    ('Chocolate ao leite 90g', 12.50),
    ('Amendoim torrado 100g', 9.00),
    ('Biscoito wafer 120g', 7.50),
    ('Café cápsula extra', 8.00),
    ('Vinho tinto meia garrafa (sem consumo)', 48.00);
    
INSERT INTO SERVICO (nome, preco_atual) VALUES
	('Lavanderia expressa', 35.00),
    ('Transfer aeroporto/rodoviária', 90.00),
    ('Café da manhã no quarto', 42.00),
    ('Massagem relaxante 50min', 140.00),
    ('Passeio de barco local', 120.00),
    ('Late check-out', 80.00),
    ('Early check-in', 75.00),
    ('Decoração romântica', 150.00),
    ('Aluguel de bicicleta (diária)', 45.00),
    ('Babá noturna (sem prestação)', 180.00);
    
INSERT INTO PESSOA (cpf, nome_completo, telefone, email) VALUES
    ('11111111101', 'Ana Clara Souza', '19991000001', 'ana.souza@email.com'),
    ('11111111102', 'Bruno Henrique Lima', '19991000002', 'bruno.lima@email.com'),
    ('11111111103', 'Carla Mendes Rocha', '19991000003', NULL),
    ('11111111104', 'Diego Alves Ferreira', '19991000004', 'diego.ferreira@email.com'),
    ('11111111105', 'Eduarda Martins Costa', '19991000005', 'eduarda.costa@email.com'),
    ('11111111106', 'Felipe Gabriel Santos', '19991000006', 'felipe.santos@email.com'),
    ('11111111107', 'Gabriela Cristina Oliveira', '19991000007', 'gabriela.oliveira@email.com'),
    ('11111111108', 'Henrique Augusto Pereira', '19991000008','henrique.pereira@email.com'),
	('11111111109', 'Isabela Fernanda Almeida', '19991000009', 'isabela.almeida@email.com'),
    ('11111111110', 'João Pedro Ribeiro', '1999000010', 'joao.ribeiro@email.com'),
    ('11111111111', 'Kamila Vitória Gomes (sem reserva)', '19991000011', 'kamila.gomes@email.com'),
    
    ('11111111112', 'Luis Paulo Soares', '1999822327', 'luis.soares@email.com'),
    ('11111111113', 'Jonathan Silva', '1999876543', 'jon.silva@email.com'),
    ('11111111114', 'Fernanda Costa Almeida', '1999812345', 'fernanda.almeida@email.com'),
    ('11111111115', 'Gabriela Martins', '1999834567', 'gabi.martins@email.com');
    
INSERT INTO HOSPEDE(cpf, rua, numero, bairro, cidade, estado, cep, pais, telefone_emergencia, nome_emergencia) VALUES
	('11111111101', 'Rua das Flores', '120', 'Centro', 'Piracicaba', 'SP', '13400100', 'Brasil', '19998000001', 'Marcos Souza'),
	('11111111102', 'Av. Brasil', '450', 'Jardim', 'Campinas', 'SP', '13010200', 'Brasil', '19998000002', 'Patrícia Lima'),
    ('11111111103', 'Rua das Flores', '125', 'Centro', 'Rio das Pedras', 'SP', '13400100', 'Brasil', '19998000003', 'Patrícia Souza'),
    ('11111111104', 'Av. Brasil', '750', 'Jardim', 'Campinas', 'SP', '13010200', 'Brasil', '19998000004', 'Fabrício Santos'),
    ('11111111105', 'Av. Brasil', '950', 'Jardim', 'Campinas', 'SP', '13010200', 'Brasil', '19998000005', 'Rafael da Costa'),
    ('11111111106', 'Rua das Flores', '150', 'Centro', 'Piracicaba', 'SP', '13400100', 'Brasil', '19998000006', 'Marcos Gabriel Santos'),
    ('11111111107', 'Rua das Flores', '172', 'Centro', 'Piracicaba', 'SP', '13400100', 'Brasil', '19998000007', 'Cristina Vieira'),
    ('11111111108', 'Av. Brasil', '450', 'Jardim', 'Campinas', 'SP', '13010200', 'Brasil', '19998000008', 'Rayssa Lima Pereira'),
	('11111111109', 'Av. Brasil', '450', 'Jardim', 'Campinas', 'SP', '13010200', 'Brasil', '19998000009', 'Frederico Almeida'),
    ('11111111110', 'Av. Brasil', '450', 'Jardim', 'Campinas', 'SP', '13010200', 'Brasil', '19998000010', 'Maria Helena Ribeiro'),
    ('11111111111', 'Av. Brasil', '450', 'Jardim', 'Campinas', 'SP', '13010200', 'Brasil', '19998000011', 'Gabriel Gomes');

INSERT INTO FUNCIONARIO (matricula, cpf, cargo, data_admissao) VALUES
    ('FUNC01', '11111111112', 'Recepcionista', '2024-02-10'),
    ('FUNC02', '11111111113', 'PAC', '2024-05-01'),
    ('FUNC03', '11111111114', 'Camareira', '2023-07-15'),
    ('FUNC04', '11111111115', 'Salva-Vidas', '2026-10-11');

INSERT INTO QUARTO (numero, codigo_bloco, nome_categoria, situacao) VALUES
	(101, 'A', 'Standard', 'Disponivel'),
	(102, 'A', 'Standard', 'Disponivel'),
	(103, 'A', 'Luxo', 'Ocupado'),
	(201, 'B', 'Luxo', 'Disponivel'),
	(202, 'B', 'Suíte Master', 'Disponivel'),
	(203, 'B', 'Standard', 'Em Manutencao'),
	(301, 'C', 'Standard', 'Disponivel'),
    (302, 'C', 'Standard', 'Disponivel'),
    (303, 'C', 'Luxo', 'Ocupado'),
    (304, 'C', 'Luxo', 'Disponivel');
    
INSERT INTO TARIFA (data_inicio_vigencia, data_fim_vigencia, valor_diaria, nome_categoria, classificacao) VALUES
  ('2026-07-01', '2026-07-31', 220.00, 'Standard', 'Alta'),
  ('2026-08-01', '2026-09-06', 160.00, 'Standard', 'Baixa'),
  ('2026-09-07', '2026-09-10', 260.00, 'Standard', 'Feriado Prolongado'),
  ('2026-09-11', '2026-12-31', 170.00, 'Standard', 'Baixa');

INSERT INTO TARIFA (data_inicio_vigencia, data_fim_vigencia, valor_diaria, nome_categoria, classificacao) VALUES
  ('2026-07-01', '2026-07-31', 340.00, 'Luxo', 'Alta'),
  ('2026-08-01', '2026-09-06', 250.00, 'Luxo', 'Baixa'),
  ('2026-09-07', '2026-09-10', 390.00, 'Luxo', 'Feriado Prolongado'),
  ('2026-09-11', '2026-12-31', 260.00, 'Luxo', 'Baixa');

INSERT INTO TARIFA (data_inicio_vigencia, data_fim_vigencia, valor_diaria, nome_categoria, classificacao) VALUES
  ('2026-07-01', '2026-07-31', 520.00, 'Suíte Master', 'Alta'),
  ('2026-08-01', '2026-09-06', 390.00, 'Suíte Master', 'Baixa'),
  ('2026-09-07', '2026-09-10', 610.00, 'Suíte Master', 'Feriado Prolongado'),
  ('2026-09-11', '2026-12-31', 410.00, 'Suíte Master', 'Baixa');

INSERT INTO RESERVA (data_prevista_checkin, data_prevista_checkout) VALUES
  ('2026-07-10', '2026-07-13'),
  ('2026-07-15', '2026-07-18'),
  ('2026-08-05', '2026-08-08'),
  ('2026-08-08', '2026-08-11'),
  ('2026-09-05', '2026-09-09'),
  ('2026-09-12', '2026-09-15'),
  ('2026-09-20', '2026-09-23'),
  ('2026-10-02', '2026-10-05'),
  ('2026-10-15', '2026-10-18'),
  ('2026-11-28', '2026-12-01'),
  ('2026-11-29', '2026-12-02'),
  ('2026-12-05', '2026-12-08'),
  ('2026-12-10', '2026-12-13'),
  ('2026-11-10', '2026-11-12');

INSERT INTO PARTICIPA (cpf_hospede, id_reserva, papel) VALUES
  ('11111111101', 1, 'Responsavel'),
  ('11111111102', 1, 'Acompanhante'),
  ('11111111102', 2, 'Responsavel'),
  ('11111111103', 3, 'Responsavel'),
  ('11111111104', 3, 'Acompanhante'),
  ('11111111104', 4, 'Responsavel'),
  ('11111111101', 5, 'Responsavel'),
  ('11111111105', 5, 'Acompanhante'),
  ('11111111105', 6, 'Responsavel'),
  ('11111111106', 6, 'Acompanhante'),
  ('11111111106', 7, 'Responsavel'),
  ('11111111107', 7, 'Acompanhante'),
  ('11111111107', 8, 'Responsavel'),
  ('11111111108', 8, 'Acompanhante'),
  ('11111111101', 9, 'Responsavel'),
  ('11111111109', 9, 'Acompanhante'),
  ('11111111101', 10, 'Responsavel'),
  ('11111111110', 10, 'Acompanhante'),
  ('11111111108', 11, 'Responsavel'),
  ('11111111109', 12, 'Responsavel'),
  ('11111111110', 13, 'Responsavel'),
  ('11111111103', 14, 'Responsavel');

UPDATE RESERVA SET status = 'Ativa', checkin_real = '2026-07-10 14:00:00' WHERE id_reserva = 1;
UPDATE RESERVA SET status = 'Ativa', checkin_real = '2026-07-15 14:00:00' WHERE id_reserva = 2;
UPDATE RESERVA SET status = 'Ativa', checkin_real = '2026-08-05 14:00:00' WHERE id_reserva = 3;
UPDATE RESERVA SET status = 'Ativa', checkin_real = '2026-08-08 14:00:00' WHERE id_reserva = 4;
UPDATE RESERVA SET status = 'Ativa', checkin_real = '2026-09-05 14:00:00' WHERE id_reserva = 5;
UPDATE RESERVA SET status = 'Ativa', checkin_real = '2026-09-12 14:00:00' WHERE id_reserva = 6;
UPDATE RESERVA SET status = 'Ativa', checkin_real = '2026-09-20 14:00:00' WHERE id_reserva = 7;
UPDATE RESERVA SET status = 'Ativa', checkin_real = '2026-10-02 14:00:00' WHERE id_reserva = 8;
UPDATE RESERVA SET status = 'Ativa', checkin_real = '2026-10-15 14:00:00' WHERE id_reserva = 9;
UPDATE RESERVA SET status = 'Ativa', checkin_real = '2026-11-28 14:00:00' WHERE id_reserva = 10;
UPDATE RESERVA SET status = 'Ativa', checkin_real = '2026-11-29 14:00:00' WHERE id_reserva = 11;
UPDATE RESERVA SET status = 'Confirmada' WHERE id_reserva = 12;
UPDATE RESERVA SET status = 'Cancelada' WHERE id_reserva = 14;


INSERT INTO OCUPACAO (data_inicio, data_fim, id_reserva, id_quarto) VALUES
  ('2026-07-10', '2026-07-13', 1, 1), 
  ('2026-07-15', '2026-07-18', 2, 2), 
  ('2026-08-05', '2026-08-08', 3, 1), 
  ('2026-08-08', '2026-08-11', 4, 1), 
  ('2026-09-05', '2026-09-09', 5, 3), 
  ('2026-09-12', '2026-09-14', 6, 4), 
  ('2026-09-14', '2026-09-15', 6, 5), 
  ('2026-09-20', '2026-09-23', 7, 7), 
  ('2026-10-02', '2026-10-05', 8, 8), 
  ('2026-10-15', '2026-10-18', 9, 9), 
  ('2026-11-28', '2026-12-01', 10, 1),
  ('2026-11-29', '2026-12-02', 11, 3);
  

INSERT INTO DIARIA (data_diaria, valor_cobrado, id_ocupacao, id_tarifa, id_quarto) VALUES
  ('2026-07-10', 220.00, 1, 1, 1),
  ('2026-07-11', 220.00, 1, 1, 1),
  ('2026-07-12', 220.00, 1, 1, 1),
  ('2026-07-15', 220.00, 2, 1, 2),
  ('2026-07-16', 220.00, 2, 1, 2),
  ('2026-07-17', 220.00, 2, 1, 2),
  ('2026-08-05', 160.00, 3, 2, 1),
  ('2026-08-06', 160.00, 3, 2, 1),
  ('2026-08-07', 160.00, 3, 2, 1),
  ('2026-08-08', 160.00, 4, 2, 1),
  ('2026-08-09', 160.00, 4, 2, 1),
  ('2026-08-10', 160.00, 4, 2, 1),
  ('2026-09-05', 250.00, 5, 6, 3),
  ('2026-09-06', 250.00, 5, 6, 3),
  ('2026-09-07', 390.00, 5, 7, 3),
  ('2026-09-08', 390.00, 5, 7, 3),
  ('2026-09-12', 260.00, 6, 8, 4),
  ('2026-09-13', 260.00, 6, 8, 4),
  ('2026-09-14', 410.00, 7, 12, 5),
  ('2026-09-20', 170.00, 8, 4, 7),
  ('2026-09-21', 170.00, 8, 4, 7),
  ('2026-09-22', 170.00, 8, 4, 7),
  ('2026-10-02', 170.00, 9, 4, 8),
  ('2026-10-15', 260.00, 10, 8, 9);

INSERT INTO CONSUMO_FRIGOBAR (quantidade, preco_unitario_praticado, data_hora, id_produto, id_reserva, matricula_funcionario) VALUES
  (2, 6.00,  '2026-07-10 18:30:00', 1, 1,  'FUNC01'),
  (1, 11.00, '2026-07-11 21:00:00', 5, 1,  'FUNC03'),
  (2, 8.50,  '2026-08-06 16:00:00', 3, 3,  'FUNC01'),
  (1, 12.50, '2026-08-07 20:15:00', 6, 3,  'FUNC03'),
  (2, 10.00, '2026-08-09 15:10:00', 4, 4,  'FUNC01'),
  (1, 9.00,  '2026-08-10 19:40:00', 7, 4,  'FUNC03'),
  (3, 11.00, '2026-09-06 22:00:00', 5, 5,  'FUNC01'),
  (2, 7.50,  '2026-09-07 17:20:00', 8, 5,  'FUNC03'),
  (2, 7.00,  '2026-09-08 11:00:00', 2, 5,  'FUNC01'),
  (2, 8.00,  '2026-09-12 09:30:00', 9, 6,  'FUNC03'),
  (1, 12.50, '2026-09-14 20:00:00', 6, 6,  'FUNC01'),
  (2, 6.00,  '2026-09-20 16:45:00', 1, 7,  'FUNC01'),
  (2, 8.50,  '2026-09-21 18:10:00', 3, 7,  'FUNC03'),
  (1, 10.00, '2026-10-02 15:00:00', 4, 8,  'FUNC01'),
  (2, 9.00,  '2026-10-15 19:00:00', 7, 9,  'FUNC03'),
  (2, 8.00,  '2026-10-16 08:50:00', 9, 9,  'FUNC01'),
  (2, 6.00,  '2026-11-28 17:00:00', 1, 10, 'FUNC01'),
  (1, 11.00, '2026-11-28 21:30:00', 5, 10, 'FUNC03'),
  (2, 7.00,  '2026-11-29 10:15:00', 2, 11, 'FUNC01'),
  (1, 7.50,  '2026-11-29 14:20:00', 8, 11, 'FUNC03');

INSERT INTO SERVICO_PRESTADO (quantidade, preco_unitario_praticado, data_hora, id_servico, id_reserva, matricula_funcionario) VALUES
  (1, 35.00,  '2026-07-11 10:00:00', 1, 1,  'FUNC03'),
  (1, 42.00,  '2026-07-12 08:30:00', 3, 1,  'FUNC03'),
  (1, 90.00,  '2026-08-05 13:30:00', 2, 3,  'FUNC01'),
  (1, 45.00,  '2026-08-06 15:00:00', 9, 3,  'FUNC02'),
  (1, 80.00,  '2026-08-11 11:30:00', 6, 4,  'FUNC01'),
  (1, 140.00, '2026-09-06 16:00:00', 4, 5,  'FUNC02'),
  (1, 150.00, '2026-09-07 19:00:00', 8, 5,  'FUNC03'),
  (2, 42.00,  '2026-09-08 09:00:00', 3, 5,  'FUNC03'),
  (1, 120.00, '2026-09-13 10:30:00', 5, 6,  'FUNC02'),
  (1, 75.00,  '2026-09-12 11:00:00', 7, 6,  'FUNC01'),
  (2, 45.00,  '2026-09-21 14:00:00', 9, 7,  'FUNC02'),
  (1, 35.00,  '2026-09-22 11:00:00', 1, 7,  'FUNC03'),
  (1, 42.00,  '2026-10-03 08:40:00', 3, 8,  'FUNC03'),
  (1, 90.00,  '2026-10-04 12:00:00', 2, 8,  'FUNC01'),
  (1, 140.00, '2026-10-16 17:00:00', 4, 9,  'FUNC02'),
  (1, 42.00,  '2026-10-17 09:15:00', 3, 9,  'FUNC03'),
  (1, 75.00,  '2026-11-28 12:30:00', 7, 10, 'FUNC01'),
  (1, 42.00,  '2026-11-29 08:20:00', 3, 10, 'FUNC03'),
  (1, 35.00,  '2026-11-29 11:00:00', 1, 11, 'FUNC03'),
  (1, 45.00,  '2026-11-29 15:30:00', 9, 11, 'FUNC02');

UPDATE RESERVA SET status = 'Finalizada', checkout_real = '2026-07-13 11:45:00' WHERE id_reserva = 1;
UPDATE RESERVA SET status = 'Finalizada', checkout_real = '2026-07-18 11:20:00' WHERE id_reserva = 2;
UPDATE RESERVA SET status = 'Finalizada', checkout_real = '2026-08-08 11:30:00' WHERE id_reserva = 3;
UPDATE RESERVA SET status = 'Finalizada', checkout_real = '2026-08-11 11:50:00' WHERE id_reserva = 4;
UPDATE RESERVA SET status = 'Finalizada', checkout_real = '2026-09-09 11:40:00' WHERE id_reserva = 5;
UPDATE RESERVA SET status = 'Finalizada', checkout_real = '2026-09-15 11:15:00' WHERE id_reserva = 6;
UPDATE RESERVA SET status = 'Finalizada', checkout_real = '2026-09-23 11:25:00' WHERE id_reserva = 7;
UPDATE RESERVA SET status = 'Finalizada', checkout_real = '2026-10-05 11:10:00' WHERE id_reserva = 8;
UPDATE RESERVA SET status = 'Finalizada', checkout_real = '2026-10-18 11:35:00' WHERE id_reserva = 9;