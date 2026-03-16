CREATE TABLE funcionario(
idFuncionario INT PRIMARY KEY AUTO_INCREMENT, 
nomeFuncionario VARCHAR(50) NOT NULL,
cpf CHAR(11) UNIQUE NOT NULL,
celular CHAR(11) NOT NULL
)

CREATE TABLE equipamento(
idEquipamento INT PRIMARY KEY AUTO_INCREMENT,
nomeEquipamento VARCHAR(50) NOT NULL,
qtd INT NOT NULL,
valorHora DECIMAL(5,2) NOT NULL
)

CREATE TABLE Cliente( 
idCliente INT PRIMARY KEY AUTO_INCREMENT,
nomeCliente VARCHAR(50) NOT NULL,
cpf CHAR(11) UNIQUE NOT NULL
) 

CREATE TABLE Aluguel (
idAluguel INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
idCliente INT NOT NULL,
idFuncionario INT NOT NULL,
dataHoraRetirada DATETIME NOT NULL,
dataHoraDevolucao DATETIME,
valorAPagar DECIMAL(10,2),
valorPago DECIMAL(10,2),
pago BIT,
formaPagamento VARCHAR(50),
qtVezes INT,
CONSTRAINT fk_ClienteAluguel FOREIGN KEY(idcliente) 
REFERENCES cliente (idCliente),
CONSTRAINT fk_FuncionarioAluguel FOREIGN KEY(idFuncionario)
REFERENCES funcionario(idFuncionario),
CONSTRAINT Ck_formaPagamento CHECK 
(formaPagamento IN ('Pix','Dinheiro','Débito','Crédito','Outros'))
) 

CREATE TABLE AluguelEquipamento (
idAluguelEquipamento INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
idEquipamento INT NOT NULL,
idAluguel INT NOT NULL,
valorItem DECIMAL(10,2),
valorUnitario DECIMAL(10,2),
qtd INT,
CONSTRAINT fk_equipamento_AluguelEquipamento FOREIGN KEY (idEquipamento) REFERENCES equipamento (idEquipamento),
CONSTRAINT fk_Aluguel_AluguelEquipamento FOREIGN KEY (idAluguel) REFERENCES aluguel(idAluguel)
)

SELECT * FROM cliente 

ALTER TABLE cliente
add tipologradouro VARCHAR (30) NOT NULL,
ADD numero VARCHAR (100) NOT NULL,
ADD nomeLogradouro VARCHAR(30) NOT NULL,
ADD complemento VARCHAR (30)

ALTER TABLE cliente
ADD email VARCHAR (30) NOT NULL

ALTER TABLE cliente 
ADD cidade CHAR (30) NOT NULL

ALTER TABLE cliente 
ADD estado CHAR (10)

/*Atividade 2*/

SELECT * FROM cliente 

INSERT INTO cliente 
(nomecliente,cpf, email, cidade, estado, tipoLogradouro, numero,nomeLogradouro, complemento)
VALUES 
('Donald','74875887453','donalddonuts@uol','Santos','SP','Avenida','543','qualquer','nulo'),

('Margarida' , '11144523354' , 'Margarida@uol.br','Sao vicente','SP','casa','33','Mora em casa','sem'),

('Patinhas' , '13344523354' , 'Patinhas@uol.br','florianopolis','SC','casa','23','Mora em casa','sem'),

('Huguinho' , '11144526354' , 'Huguinho@gmail.br','Santos','SP','','','',''),

('Luizinho' , '11147523354' , 'Luizinho@gmail.br','Praia Grande','SP','','','',''),

('Zezinho' , '12144523354' , 'Zezinho@gmail.br','Sao vicente','SP','casa','87','Mora em casa','sem'),

('Pardal' , '11144923354' , 'Pardal@uol.br','Santos','SP','casa','54','Mora em casa','sem'),

('Ze carioca' , '11143723354' , '','Rio de Janeiro','RJ','casa','998','Mora em casa','sem'),

('Mickey' , '11144523994' , 'Mickey@hotmail.br','Sao vicente','SP','casa','33','Mora em casa','sem')

 /**/
UPDATE cliente
SET nomeLogradouro = 'rainha'
    WHERE idcliente=4

    UPDATE cliente
SET complemento = 'mora em casa'
    WHERE idcliente=4

    /**/


UPDATE cliente
SET complemento='nulo'
WHERE idcliente=1,

 /*Atividade 3*/
 
 SELECT * FROM cliente 
 
INSERT INTO cliente 
(nomecliente,cpf, email, cidade, estado, tipoLogradouro, numero,nomeLogradouro, complemento)
VALUES 

('Minie','63546465454','mineygirl@gmail.com','Recife','PE','Rua','534','dos lacos',NULL),
('Pateta','54653889876','patetahey@gmsil.com','Sao Paulo','SP','Avenida','53','paqueta',NULL),
('Branca de Neve','66545576598','brancadenevinha@hotmail.com','São Joaquim','SC','Rua','76','maca',NULL),
('Aladin','65575465678','Aladimmagias@gmail.com','Belem','PA','Avenida','654','genial',NULL),
('Cinderela','79889885488','cinderelasapatinho@hotmail.com','Goiania','GO','Rua','1','Cristal','mora em casa'),
('Mulan','12309887545','mulanguerreira@gmail.com','Rio das Ostras','RJ','Avenida','9','Flecha',NULL),
('Moana','65478789929','Moanamaui@gmail.com','Parati','RJ','Avenida','1','Aguas',NULL),
('Asnésio','76423737656','asnesio@uol.com','Belo Horizonte','MG','Rua','765','bronze',NULL),
('Maga Patológica','50060070090','magapatol@gmail.com','Cubatao','SP','Avenida','3','varinha',NULL),
('Capitão Boeing','43426695343','capitaozao@uol.com','Manaus','AM','Rua','97','Navio','mora em casa'),
('Pão Duro Mac Money','75321678998','paodomoney@ig.com','Osasco','SP','Avenida','63','Dinheiro',NULL)


 /**/
UPDATE cliente
SET nomeLogradouro = 'rainha'
    WHERE idcliente=4

    UPDATE cliente
SET complemento = 'mora em casa'
    WHERE idcliente=4
/**/    

UPDATE cliente
SET nomeLogradouro = 'patas'
    WHERE idcliente=5

    UPDATE cliente
SET complemento = 'mora em casa'
    WHERE idcliente=5
 /**/
 UPDATE cliente
SET nomeLogradouro = 'zeze'
    WHERE idcliente=8

    UPDATE cliente
SET complemento = 'mora em casa'
    WHERE idcliente=8
 /**/
 UPDATE cliente
SET nomeLogradouro = 'perdei'
    WHERE idcliente=9

    UPDATE cliente
SET complemento = 'mora em casa'
    WHERE idcliente=9   
  /**/
UPDATE cliente                            /*Essa parte não fiz*/
SET nomeLogradouro = 'riozios'
    WHERE idcliente=10

    UPDATE cliente
SET complemento = 'mora em casa'
    WHERE idcliente=10

	 /**/    
	 UPDATE cliente
SET nomeLogradouro = 'disney'
    WHERE idcliente=11

    UPDATE cliente
SET complemento = 'mora em casa'
    WHERE idcliente=11
    /**/


/*Atividade 4*/

SELECT * FROM funcionario

INSERT INTO funcionario
(nomefuncionario,cpf,celular)
VALUES

('Cebolinha','75366737989','13856773845'),
('Cascão','08843543765','13827860475'),
('Chico Bento','32373486903','13866437685')


/*Atividade 5*/

SELECT * FROM cliente 

SELECT * FROM equipamento 

SELECT * FROM funcionario
SELECT * FROM aluguel
SELECT * FROM aluguelequipamento
INSERT INTO equipamento
(nomeEquipamento,qtd,valorHora)
VALUES 
('Cadeiras 02 posições',50,2.00),
('Cadeiras 04 posições',100,3.50),
('Guarda Sol P',40,2.00),
('Guarda Sol G',60,3.00),
('Mesinha',30,1.50)

 /*atividade 6*/
 
INSERT INTO aluguel
(idCliente, idFuncionario, dataHoraRetirada,dataHoraDevolucao,valorAPagar, valorPago, pago, formaPagamento, qtVezes)
VALUES
(11,1,'2024-12-08 15:00:00','24-12-08 17:00',4.00,4.00,1,'dinheiro',NULL)
 
INSERT INTO aluguelequipamento
(idEquipamento, idAluguel, valorItem, valorUnitario, qtd)
VALUES
(1,LAST_INSERT_ID(),4.00,2.00,1)
 
UPDATE equipamento
SET qtd=qtd-1 
WHERE idEquipamento =1

/* atividade 7*/

INSERT INTO Aluguel (idFuncionario, idCliente, dataHoraRetirada, qtVezes)
VALUES (
    (SELECT idFuncionario FROM Funcionario 
	 WHERE nomeFuncionario = 'Chico Bento'),
    (SELECT idCliente     FROM Cliente
	 WHERE nomeCliente = 'Mickey'),
    '2024-12-10 14:00:00', 3
    );
    
UPDATE Equipamento
SET qtd = qtd - 2
WHERE nomeEquipamento = 'Cadeiras 04 podições';
UPDATE Equipamento
SET qtd = qtd - 1
WHERE nomeEquipamento = 'Guarda Sol G';

/*Atividade 8*/
SELECT * FROM equipamento

SELECT * FROM aluguel

INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada) 
VALUES (1, 1, '2024-12-27 09:00:00');
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorItem,valorUnitario, qtd)
VALUES (3, LAST_INSERT_ID(), 2.00, 2.00, 1);

INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada) 
VALUES (2, 1, '2024-12-27 09:30:00');
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorItem, valorUnitario, qtd)
VALUES (3, LAST_INSERT_ID(), 2.00, 2.00, 1);

INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada) 
VALUES (3, 1, '2024-12-27 10:00:00');
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorItem, valorUnitario, qtd) 
VALUES (3, LAST_INSERT_ID(), 2.00, 2.00, 1);
 
 SELECT * FROM equipamento
 
UPDATE Equipamento SET qtd = qtd - 3 WHERE idEquipamento = 3;
 
 
 /*Atividade 9*/
 
 SELECT * FROM aluguel 
 SELECT * FROM funcionario
 SELECT * FROM equipamento
 SELECT * FROM aluguelequipamento 
 
INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada, dataHoradevolucao, valorAPagar, valorPago, pago, FormaPagamento,qtVezes) 
VALUES (4, 3, '2024-12-28 11:00:00', '2024-12-28 15:00:00', 10.00, 10.00, 1, 'PIX', NULL );
SET @id_p1 = LAST_INSERT_ID();                    /* declarar e atribuir variável no sql*/
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) 
VALUES (2, @id_p1, 3.50, 7.00, 2);
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) 
VALUES (4, @id_p1, 3.00, 3.00, 1);

INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada, dataHoradevolucao, valorAPagar, valorPago, pago, FormaPagamento,qtVezes) 
VALUES (5, 3, '2024-12-28 11:00:00', '2024-12-28 15:00:00', 10.00, 10.00, 1, 'DINHEIRO', NULL );
SET @id_p2 = LAST_INSERT_ID();
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) 
VALUES (2, @id_p2, 3.50, 7.00, 2);
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) 
VALUES (4, @id_p2, 3.00, 3.00, 1);

INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada, dataHoradevolucao, valorAPagar, valorPago, pago, FormaPagamento,qtVezes) 
VALUES (6, 3, '2024-12-28 11:00:00', '2024-12-28 15:00:00', 10.00, 10.00, 1, 'DEBITO', NULL );
SET @id_p3 = LAST_INSERT_ID();
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) 
VALUES (2, @id_p3, 3.50, 7.00, 2);
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) 
VALUES (4, @id_p3, 3.00, 3.00, 1);

INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada, dataHoradevolucao, valorAPagar, valorPago, pago, FormaPagamento,qtVezes) 
VALUES (7, 3, '2024-12-28 11:00:00', '2024-12-28 15:00:00', 10.00, 10.00, 1, 'PIX', NULL );
SET @id_p4 = LAST_INSERT_ID();
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) 
VALUES (2, @id_p4, 3.50, 7.00, 2);
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) 
VALUES (4, @id_p4, 3.00, 3.00, 1);

INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada, dataHoradevolucao, valorAPagar, valorPago, pago, FormaPagamento,qtVezes) 
VALUES (8, 3, '2024-12-28 11:00:00', '2024-12-28 15:00:00', 10.00, 10.00, 1, 'DINHEIRO', NULL );
SET @id_p5 = LAST_INSERT_ID();
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) 
VALUES (2, @id_p5, 3.50, 7.00, 2);
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) 
VALUES (4, @id_p5, 3.00, 3.00, 1);

INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada, dataHoradevolucao, valorAPagar, valorPago, pago, FormaPagamento,qtVezes) 
VALUES (10, 3, '2024-12-28 11:00:00', '2024-12-28 15:00:00', 10.00, 10.00, 1, 'PIX', NULL );
SET @id_p6 = LAST_INSERT_ID();
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) 
VALUES (2, @id_p6, 3.50, 7.00, 2);
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) 
VALUES (4, @id_p6, 3.00, 3.00, 1);

UPDATE Equipamento SET qtd = qtd - 12 WHERE idEquipamento = 2;
UPDATE Equipamento SET qtd = qtd- 6 WHERE idEquipamento = 4;

/* Atividade 10 Listar o nome e os contatos de todos os clientes da barraca em ordem alfabética. */

SELECT nomeCliente, email
FROM cliente
ORDER BY nomeCliente ASC

/* 11 Listar o nome e o contato telefônico de todos os funcionários da barraca em ordem alfabética*/
 
SELECT nomeFuncionario, celular 
FROM Funcionario 
ORDER BY nomeFuncionario ASC;
 
/* 12 Listar todos os dados dos aluguéis realizados em ordem de data da mais antiga para a mais nova*/
SELECT * FROM aluguel
ORDER BY dataHoraRetirada;
 
/* 13 Listar nome, cidade e estado de todos os clientes da baixada santista em ordem alfabética por nome*/
SELECT nomeCliente, cidade, estado FROM cliente
WHERE cidade IN (
    'Santos',
    'São Vicente',
    'Guarujá',
    'Praia Grande',
    'Cubatão',
    'Bertioga',
    'Itanhaém',
    'Mongaguá',
    'Peruíbe'
)
ORDER BY nomeCliente ASC
 
/* 14 Listar todos os produtos e a quantidade de estoque do produto que tem mais itens para o que tem menos.
*/
SELECT nomeEquipamento, qtd FROM equipamento 
ORDER BY qtd DESC;

/*15 Listar o nome, a cidade e o estado de todos os clientes que moram em casa em ordem alfabética.*/
SELECT
nomeCliente AS nome /*alias para coluna */,
cidade,
estado
FROM cliente 
WHERE complemento like 'Casa%' OR complemento IS NULL
ORDER BY nomeCliente ASC;
 
/*16 Listar o nome de todos os clientes e o estado daqueles que não vivem no estado de SP*/
SELECT nomeCliente, estado
FROM cliente
WHERE estado <> 'SP' /*diferente */
 
/*17 Listar o nome de todos os clientes que começam com a letra A*/
SELECT nomeCliente 
FROM cliente
WHERE nomeCliente LIKE 'A%'
 
/*18 Listar todos os dados dos clientes 
que começam com a letra M e vivam no estado de PE*/
SELECT * FROM cliente
WHERE nomeCliente LIKE 'M%' AND estado='PE'
 
/* 19 Listar apenas as cadeiras e a quantidade que possui em estoque em ordem de quantidade,
da que mais possui itens para a que menos possui.*/
SELECT nomeEquipamento, qtd
FROM Equipamento
WHERE nomeEquipamento LIKE '%Cadeira%'
ORDER BY qtd DESC;
 
/* 20 Listar todos os dados dos alugueis que ocorreram entre 25/12 e 31/12 de 2024 em ordem de data da mais antiga para a mais nova.*/
SELECT * 
FROM aluguel
WHERE dataHoraRetirada BETWEEN '2024-12-25 00:00:00' 
AND '2024-12-31 23:59:59'
ORDER BY dataHoraRetirada ASC



 
 
 