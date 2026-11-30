USE Pousada;

-- =====================================================================
-- CONSULTAS DO TEMA 06 (POUSADA COM TARIFA POR TEMPORADA)
-- =====================================================================

-- 1. Hospedes com mais de 3 hospedagens (como responsavel ou acompanhante)
SELECT p.cpf,
       p.nome_completo,
       COUNT(pt.id_reserva) AS total_hospedagens
  FROM HOSPEDE h
  JOIN PESSOA p     ON p.cpf = h.cpf
  JOIN PARTICIPA pt ON pt.cpf_hospede = h.cpf
 GROUP BY p.cpf, p.nome_completo
HAVING COUNT(pt.id_reserva) > 3;
-- #   cpf	   | nome_completo	  | total_hospedagens
-- 11111111101 | Ana Clara Souza  |        4

-- 2. Caso de borda: Hospedes cadastrados sem nenhuma reserva (LEFT JOIN)
SELECT p.cpf,
       p.nome_completo,
       h.cidade,
       h.estado
  FROM HOSPEDE h
  JOIN PESSOA p          ON p.cpf = h.cpf
  LEFT JOIN PARTICIPA pt ON pt.cpf_hospede = h.cpf
 WHERE pt.id_reserva IS NULL;
-- # cpf	    |	nome_completo	                   |	cidade	estado
-- 11111111111	|	Kamila Vitória Gomes (sem reserva) |	Campinas	SP


-- 3. Caso de borda: Produtos do frigobar sem nenhuma venda e Servicos sem uso
SELECT 'Produto sem venda' AS tipo,
       pr.id_produto AS id,
       pr.nome,
       pr.preco_atual
  FROM PRODUTO pr
  LEFT JOIN CONSUMO_FRIGOBAR cf ON cf.id_produto = pr.id_produto
 WHERE cf.id_consumo IS NULL
UNION ALL
SELECT 'Servico sem uso' AS tipo,
       s.id_servico AS id,
       s.nome,
       s.preco_atual
  FROM SERVICO s
  LEFT JOIN SERVICO_PRESTADO sp ON sp.id_servico = s.id_servico
 WHERE sp.id_servico_prestado IS NULL;
 -- # tipo				|	id	|		nome								|	preco_atual
-- Produto sem venda	|	10	|	Vinho tinto meia garrafa (sem consumo)	|	48.00
-- Servico sem uso		|	10	|	Babá noturna (sem prestação)			|	180.00


-- 4. Reservas em aberto (status 'Ativa') e seus respectivos quartos atuais
SELECT r.id_reserva,
       p.nome_completo AS responsavel,
       r.data_prevista_checkin,
       r.data_prevista_checkout,
       q.codigo_bloco,
       q.numero AS numero_quarto,
       q.nome_categoria
  FROM RESERVA r
  JOIN PARTICIPA pt ON pt.id_reserva = r.id_reserva AND pt.papel = 'Responsavel'
  JOIN PESSOA p     ON p.cpf = pt.cpf_hospede
  JOIN OCUPACAO o   ON o.id_reserva = r.id_reserva
  JOIN QUARTO q     ON q.id_quarto = o.id_quarto
 WHERE r.status = 'Ativa';
 -- # id_reserva	|responsavel					|data_prevista_checkin	|data_prevista_checkout	|codigo_bloco	|numero_quarto	|nome_categoria
-- 	10				|Ana Clara Souza				|2026-11-28				|2026-12-01				|	A			|101			|Standard
-- 	11				|Henrique Augusto Pereira		|2026-11-29				|2026-12-02				|	A			|103			|Luxo


-- 5. Estadia que cruzou mudanca de temporada/tarifa (detalhamento de diarias)
SELECT d.id_diaria,
       o.id_reserva,
       q.numero AS quarto,
       d.data_diaria,
       t.classificacao AS temporada,
       d.valor_cobrado
  FROM DIARIA d
  JOIN OCUPACAO o ON o.id_ocupacao = d.id_ocupacao
  JOIN QUARTO q   ON q.id_quarto = d.id_quarto
  JOIN TARIFA t   ON t.id_tarifa = d.id_tarifa
 WHERE o.id_reserva = 5
 ORDER BY d.data_diaria;
-- # id_diaria	|id_reserva		|quarto		|data_diaria	|temporada			|valor_cobrado
-- 		13		|5				|103		|2026-09-05		|Baixa				|250.00
-- 		14		|5				|103		|2026-09-06		|Baixa				|250.00
-- 		15		|5				|103		|2026-09-07		|Feriado Prolongado	|390.00
-- 		16		|5				|103		|2026-09-08		|Feriado Prolongado	|390.00

-- 6. Reserva com troca de quarto durante a mesma estadia
SELECT r.id_reserva,
       p.nome_completo AS responsavel,
       o.id_ocupacao,
       q.codigo_bloco,
       q.numero AS quarto,
       q.nome_categoria,
       o.data_inicio,
       o.data_fim
  FROM RESERVA r
  JOIN PARTICIPA pt ON pt.id_reserva = r.id_reserva AND pt.papel = 'Responsavel'
  JOIN PESSOA p     ON p.cpf = pt.cpf_hospede
  JOIN OCUPACAO o   ON o.id_reserva = r.id_reserva
  JOIN QUARTO q     ON q.id_quarto = o.id_quarto
 WHERE r.id_reserva = 6
 ORDER BY o.data_inicio;
--  # id_reserva	|responsavel			|id_ocupacao	|codigo_bloco	|quarto		|nome_categoria		|data_inicio	|data_fim
-- 		6			|Eduarda Martins Costa	|6				|B				|201		|Luxo				|2026-09-12		|2026-09-14
-- 		6			|Eduarda Martins Costa	|7				|B				|202		|Suíte Master		|2026-09-14		|2026-09-15

-- 7. Faturamento total de frigobar por produto (incluindo os sem venda)
SELECT pr.id_produto,
       pr.nome,
       COALESCE(SUM(cf.quantidade), 0) AS qtd_vendida,
       COALESCE(SUM(cf.quantidade * cf.preco_unitario_praticado), 0.00) AS total_frigobar
  FROM PRODUTO pr
  LEFT JOIN CONSUMO_FRIGOBAR cf ON cf.id_produto = pr.id_produto
 GROUP BY pr.id_produto, pr.nome
 ORDER BY total_frigobar DESC;
 -- # id_produto	|nome									|qtd_vendida	|total_frigobar
-- 		5			|Cerveja lata 350ml						|5				|55.00
-- 		1			|Água mineral sem gás 500ml				|6				|36.00
-- 		3			|Refrigerante lata 350ml				|4				|34.00
-- 		9			|Café cápsula extra						|4				|32.00
-- 		4			|Suco natural garrafa 300ml				|3				|30.00
-- 		2			|Água mineral com gás 500ml				|4				|28.00
-- 		7			|Amendoim torrado 100g					|3				|27.00
-- 		6			|Chocolate ao leite 90g					|2				|25.00
-- 		8			|Biscoito wafer 120g					|3				|22.50
-- 		10			|Vinho tinto meia garrafa (sem consumo)	|0				|0.00


-- 8. Total de servicos prestados por funcionario
SELECT f.matricula,
       p.nome_completo AS funcionario,
       f.cargo,
       COUNT(sp.id_servico_prestado) AS qtd_lancamentos,
       COALESCE(SUM(sp.quantidade * sp.preco_unitario_praticado), 0.00) AS total_servicos
  FROM FUNCIONARIO f
  JOIN PESSOA p                ON p.cpf = f.cpf
  LEFT JOIN SERVICO_PRESTADO sp ON sp.matricula_funcionario = f.matricula
 GROUP BY f.matricula, p.nome_completo, f.cargo
 ORDER BY total_servicos DESC;
 -- # matricula		|funcionario			|cargo			|qtd_lancamentos	|total_servicos
-- 		FUNC02		|Jonathan Silva			|PAC			|6					|580.00
-- 		FUNC03		|Fernanda Costa Almeida	|Camareira		|9					|507.00
-- 		FUNC01		|Luis Paulo Soares		|Recepcionista	|5					|410.00
-- 		FUNC04		|Gabriela Martins		|Salva-Vidas	|0					|0.00


-- 9. Quantidade de reservas por status
SELECT status,
       COUNT(*) AS total_reservas
  FROM RESERVA
 GROUP BY status
 ORDER BY total_reservas DESC;
 -- # status	|total_reservas
-- 	Finalizada	|9
-- 	Ativa		|2
-- 	Confirmada	|1
-- 	Pendente	|1
-- 	Cancelada	|1


-- 10. Conta consolidada das reservas finalizadas a partir da view
DESCRIBE vw_conta_reserva;
-- 10. Conta consolidada das reservas finalizadas a partir da view
SELECT v.*,
       r.status
  FROM vw_conta_reserva v
  JOIN RESERVA r ON r.id_reserva = v.id_reserva
 WHERE r.status = 'Finalizada'
 ORDER BY v.id_reserva;
 -- # id_reserva	|hospede_responsavel			|total_diarias	|total_frigobar	|total_servicos	|total_conta	|status
-- 		1			|Ana Clara Souza				|660.00			|23.00			|77.00			|760.00			|Finalizada
-- 		2			|Bruno Henrique Lima			|660.00			|0.00			|0.00			|660.00			|Finalizada
-- 		3			|Carla Mendes Rocha				|480.00			|29.50			|135.00			|644.50			|Finalizada
-- 		4			|Diego Alves Ferreira			|480.00			|29.00			|80.00			|589.00			|Finalizada
-- 		5			|Ana Clara Souza				|1280.00		|62.00			|374.00			|1716.00		|Finalizada
-- 		6			|Eduarda Martins Costa			|930.00			|28.50			|195.00			|1153.50		|Finalizada
-- 		7			|Felipe Gabriel Santos			|510.00			|29.00			|125.00			|664.00			|Finalizada
-- 		8			|Gabriela Cristina Oliveira		|170.00			|10.00			|132.00			|312.00			|Finalizada
-- 		9			|Ana Clara Souza				|260.00			|34.00			|182.00			|476.00			|Finalizada

 
-- =====================================================================
-- TESTES DE INTEGRIDADE (RODAR UM POR VEZ - TODOS DEVEM DAR ERRO 1644)
-- =====================================================================

-- Teste RN06: Tentar inserir tarifa com data sobreposta para 'Standard' (deve falhar)
INSERT INTO TARIFA (data_inicio_vigencia, data_fim_vigencia, valor_diaria, nome_categoria, classificacao)
VALUES ('2026-07-15', '2026-07-20', 230.00, 'Standard', 'Alta');

-- Teste RN08: Tentar criar reserva ja com status 'Ativa' sem responsavel (deve falhar)
INSERT INTO RESERVA (data_prevista_checkin, data_prevista_checkout, status)
VALUES ('2026-12-20', '2026-12-23', 'Ativa');

-- Teste RN09: Tentar ocupar o Quarto 1 (101) em periodo que conflita com a reserva 10 (deve falhar)
INSERT INTO OCUPACAO (data_inicio, data_fim, id_reserva, id_quarto)
VALUES ('2026-11-29', '2026-12-01', 11, 1);

-- Teste RN10: Tentar lancar diaria fora do periodo da ocupacao 11 (28/11 a 01/12) (deve falhar)
INSERT INTO DIARIA (data_diaria, valor_cobrado, id_ocupacao, id_tarifa, id_quarto)
VALUES ('2026-12-05', 170.00, 11, 4, 1);

-- Teste RN11: Tentar lancar diaria usando tarifa de 'Luxo' (id_tarifa 8) em quarto 'Standard' (id_quarto 1) (deve falhar)
INSERT INTO DIARIA (data_diaria, valor_cobrado, id_ocupacao, id_tarifa, id_quarto)
VALUES ('2026-11-30', 260.00, 11, 8, 1);

-- Teste RN12: Tentar lancar consumo de frigobar em reserva 'Finalizada' (id_reserva 1) (deve falhar)
INSERT INTO CONSUMO_FRIGOBAR (quantidade, preco_unitario_praticado, id_produto, id_reserva, matricula_funcionario)
VALUES (1, 6.00, 1, 1, 'FUNC01'); 