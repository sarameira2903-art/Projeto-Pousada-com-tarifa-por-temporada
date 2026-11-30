USE Pousada;

-- 1. VIOLACAO DE INTEGRIDADE REFERENCIAL (FK)
-- Tenta apagar um hospede que ja possui participacao em reserva (ON DELETE RESTRICT)
DELETE FROM HOSPEDE
 WHERE cpf = '11111111101';
-- 0	193	20:16:13	DELETE FROM HOSPEDE	WHERE cpf = '11111111101'	Error Code: 1451. Cannot delete or update a parent row: a foreign key constraint fails (`pousada`.`participa`, CONSTRAINT `fk_participa_hospede` FOREIGN KEY (`cpf_hospede`) REFERENCES `hospede` (`cpf`) ON DELETE RESTRICT ON UPDATE RESTRICT)	0.078 sec


-- 2. VIOLACAO DE CHAVE (PRIMARY KEY / UNIQUE)
-- Tenta inserir um bloco com codigo 'A', que ja existe na tabela BLOCO
INSERT INTO BLOCO (codigo, nome)
VALUES ('A', 'Bloco Duplicado');
-- 0	194	20:17:16	INSERT INTO BLOCO (codigo, nome)	VALUES ('A', 'Bloco Duplicado')	Error Code: 1054. Unknown column 'nome' in 'field list'	0.031 sec

-- 3. VIOLACAO DE DOMINIO (CHECK / ENUM / TIPO DE DADO)
-- Tenta inserir uma reserva com status fora do dominio permitido ('Em Andamento')
INSERT INTO RESERVA (data_prevista_checkin, data_prevista_checkout, status)
VALUES ('2026-12-10', '2026-12-12', 'Em Andamento');
-- 0	195	20:17:55	INSERT INTO RESERVA (data_prevista_checkin, data_prevista_checkout, status)	VALUES ('2026-12-10', '2026-12-12', 'Em Andamento')	Error Code: 1265. Data truncated for column 'status' at row 1	0.031 sec