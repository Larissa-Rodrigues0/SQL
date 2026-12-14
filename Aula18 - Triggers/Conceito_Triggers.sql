/*=================================
   Conceito de Triggers (Gatilhos)
===================================

O que são Triggers?
===================

Triggers são objetos de banco de dados associados 
a uma tabela que são automaticamente executados 
(disparados) quando ocorre um evento DML  
específico (INSERT, UPDATE ou DELETE) nessa tabela.

Pense em um Trigger como um procedimento armazenado 
que não é chamado explicitamente, mas sim invocado 
pelo próprio SGBD quando uma condição é atendida.

Quando utilizar Triggers?
=========================

-Auditoria (Logging): Registrar em uma tabela de 
log todas as alterações importantes feitas em 
outra tabela.

-Sincronização de Dados e Controle de Estoque: 
Atualizar automaticamente o estoque após uma 
compra ou venda (Exemplo clássico).

Vantagens:  
==========

Centralização da Lógica: A regra de negócio é 
aplicada no nível do banco de dados, garantindo 
que qualquer aplicação que acesse os dados siga 
a mesma regra.

Automatização: Reduz a necessidade de código na 
aplicação para lidar com tarefas repetitivas.

#Sintaxe*/


CREATE TRIGGER nome_do_trigger
{BEFORE | AFTER} 
{INSERT | UPDATE | DELETE} ON nome_da_tabela
FOR EACH ROW
BEGIN
    #Corpo do Trigger: Aqui vai o código SQL 
END;

/*
Momento:BEFORE ou AFTER indica se o Trigger deve 
ser disparado antes ou depois da operação DML.

Evento: INSERT, UPDATE ou DELETE o evento DML 
que dispara o Trigger.

Tabela: ON nome_da_tabela, a tabela à qual o 
Trigger está associado.

Nível: FOR EACH ROW, o Trigger é executado uma 
vez para cada linha afetada pelo comando DML .

Variáveis Especiais: NEW e OLD

Dentro do corpo do Trigger, podemos acessar os 
dados da linha que está sendo manipulada.*/

/*Exemplo 1: Controle de Estoque na Compra de
produtos (AFTER INSERT em itens_nfc).Quando um 
item é inserido na tabela itens_nfc, o estoque 
do produto correspondente deve ser aumentado.*/

DELIMITER //
DROP TRIGGER IF EXISTS tr_entrada_estoque //
CREATE TRIGGER tr_entrada_estoque
AFTER INSERT ON itens_nfc
FOR EACH ROW
BEGIN
    ## ação a ser realizada ##
    UPDATE produtos 
    SET estoque = estoque + NEW.quantidade
    WHERE id_produto = NEW.id_produto;
END
//
DELIMITER ;

/*Primeiro,insira o cabeçalho da nota (NF 20040)*/

INSERT INTO nf_compras 
(id_nfc,emissao,id_fornecedor, id_fp, valor)
VALUES 
(20040, "2026-05-07", 1, 1, 3500.00);

/*Evento:irá disparar o Trigger tr_entrada_estoque*/
INSERT INTO itens_nfc 
(id_nfc, id_produto, quantidade, custo)
VALUES 
(20040, 1, 10, 350.00);

/*=====================================================*/

/*Exemplo 2:Criar um Trigger que, ao registrar 
um item vendido na tabela itens_nfv, diminua a 
quantidade no estoque do produto correspondente.*/

DELIMITER //
DROP TRIGGER IF EXISTS tr_saida_estoque //
CREATE TRIGGER tr_saida_estoque
AFTER INSERT ON itens_nfv
FOR EACH ROW
BEGIN
    UPDATE produtos
    SET estoque = estoque - NEW.quantidade
    WHERE id_produto = NEW.id_produto;
END
//
DELIMITER ;

/*Primeiro, insira o cabeçalho da nota (NF 24) */

INSERT INTO nf_vendas 
(id_nfv, emissao, id_cliente, id_vendedor, id_fp, valor)
VALUES 
(24, "2026-05-30", 1, 2, 1, 4200.00);

/*Essa inserção irá disparar o Trigger tr_saida_estoque*/

INSERT INTO itens_nfv 
(id_nfv, id_produto, quantidade, venda)
VALUES 
(24, 6, 2, 2100.00);

/*=====================================================*/

/*Exemplo 3:Criar um gatilho que no momento de 
deletar uma nota fiscal de venda verifique se 
a mesma possui itens. Caso afirmativo primeiro 
deleta os itens da NF e depois o cabeçalho da 
nota.*/

DELIMITER //
DROP TRIGGER IF EXISTS tr_apaga_nfv //
CREATE TRIGGER tr_apaga_nfv 
BEFORE DELETE ON nf_vendas
FOR EACH ROW
BEGIN
  #Ação 
  IF (old.id_nfv IN (SELECT DISTINCT(id_nfv) 
                     FROM itens_nfv)) THEN
    DELETE FROM itens_nfv 
    WHERE id_nfv = old.id_nfv;
  END IF;    
END
//
DELIMITER ;

/*Este comando irá disparar o Trigger tr_apaga_nfv 
antes de tentar deletar a nota fiscal de venda.
Evento (comando externo)*/

DELETE FROM nf_vendas WHERE id_nfv = 24;

/*=============================================*/

/*Exemplo 4:Criar uma trigger que identifique 
se o cliente faz aniversário no mesmo mês da 
compra que esta efetuando e aplique um desconto 
de 30% no valor da nota fiscal do mesmo*/

DELIMITER //
DROP TRIGGER IF EXISTS tr_desconto_venda //
CREATE TRIGGER tr_desconto_venda
BEFORE INSERT ON nf_vendas
FOR EACH ROW
BEGIN
   ## Ação 
     IF (MONTH(new.emissao)= (SELECT MONTH(datan) FROM clientes
                              WHERE id_cliente=new.id_cliente)) THEN
       SET new.valor = new.valor - (new.valor*0.30);     
     END IF;   
END
//
DELIMITER ;

/*O Trigger será disparado e alterará o valor de 3500.00 para 
2450.00 antes da inserção (Cliente 6 nasce em 1985-11-25 e 
Cliente 1 em 1992-07-15)*/

INSERT INTO nf_vendas 
(emissao, id_cliente, id_vendedor, id_fp, valor)
VALUES ("2026-11-10", 6, 1, 1, 3500.00);

INSERT INTO nf_vendas 
(emissao, id_cliente, id_vendedor, id_fp, valor)
VALUES ("2026-07-15", 1, 1, 1, 3500.00);
