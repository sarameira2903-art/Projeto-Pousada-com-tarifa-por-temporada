USE Pousada;

-- =====================================================================
-- 1. OPERACOES VALIDAS DE UPDATE E DELETE (CRUD)
-- =====================================================================

-- UPDATE valido: reajustar preco atual de um produto sem afetar consumos ja registrados
UPDATE PRODUTO
   SET preco_atual = 6.50
 WHERE id_produto = 1;

-- Conferir que os consumos antigos mantiveram o preco_unitario_praticado (6.00)
SELECT id_consumo, id_produto, preco_unitario_praticado
  FROM CONSUMO_FRIGOBAR
 WHERE id_produto = 1;

-- DELETE valido: remover um acompanhante de uma reserva 'Pendente' (id_reserva = 13)
-- Primeiro inserimos um acompanhante temporario na reserva 13 e depois removemos:
INSERT INTO PARTICIPA (cpf_hospede, id_reserva, papel)
VALUES ('11111111102', 13, 'Acompanhante');

DELETE FROM PARTICIPA
 WHERE cpf_hospede = '11111111102'
   AND id_reserva = 13;

-- =====================================================================
-- 2. TESTES DE BLOQUEIO EM DELETE/UPDATE (RODAR UM POR VEZ - DEVEM DAR ERRO)
-- =====================================================================

-- Teste RN08 (DELETE): tentar remover o responsavel de reserva 'Finalizada' (deve dar Error 1644)
DELETE FROM PARTICIPA
 WHERE id_reserva = 1
   AND papel = 'Responsavel';

-- Teste FK (ON DELETE RESTRICT): tentar apagar um hospede que possui reservas (deve dar Error 1451)
DELETE FROM HOSPEDE
 WHERE cpf = '11111111101';