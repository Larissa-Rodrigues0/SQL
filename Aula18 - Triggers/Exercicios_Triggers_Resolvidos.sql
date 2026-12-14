/*=============================================
   Lista de Exercícios - Triggers (Gatilhos)
   Banco de Dados: empresa_sa
===============================================*/

USE empresa_sa;

/*Exercício 1: Criar um Trigger (AFTER DELETE em 
itens_nfv) que devolva ao campo estoque da tabela 
produtos a quantidade do produto removida da venda. 
Em seguida, simule a exclusão de um item de venda 
para testar o disparo.*/

DELIMITER //
DROP TRIGGER IF EXISTS tr_estorno_estoque_venda //
CREATE TRIGGER tr_estorno_estoque_venda
AFTER DELETE ON itens_nfv
FOR EACH ROW
BEGIN
    ## ação a ser realizada ##
    UPDATE produtos
    SET estoque = estoque + OLD.quantidade
    WHERE id_produto = OLD.id_produto;
END
//
DELIMITER ;

/*Essa exclusão irá disparar o Trigger 
tr_estorno_estoque_venda*/

/* Evento: remove o produto 31 da nota fiscal de venda 23 */
DELETE FROM itens_nfv 
WHERE id_nfv = 23 AND id_produto = 31;

/*=============================================*/

/*Exercício 2: Criar um Trigger (AFTER UPDATE em 
itens_nfc) que ajuste o estoque em produtos de 
acordo com a alteração feita na quantidade do item. 
Em seguida, execute uma atualização em itens_nfc 
para testar.*/

DELIMITER //
DROP TRIGGER IF EXISTS tr_atualiza_estoque_compra //
CREATE TRIGGER tr_atualiza_estoque_compra
AFTER UPDATE ON itens_nfc
FOR EACH ROW
BEGIN
    ## ação a ser realizada ##
    UPDATE produtos
    SET estoque = estoque + (NEW.quantidade - OLD.quantidade)
    WHERE id_produto = NEW.id_produto;
END
//
DELIMITER ;

/*Essa atualização irá disparar o Trigger 
tr_atualiza_estoque_compra*/

/* Evento: altera a quantidade do produto 1 na NF 2001 de 
5 para 8 (+3 no estoque) */
UPDATE itens_nfc SET quantidade = 8
WHERE id_nfc = 2001 AND id_produto = 1;


/*=============================================*/

/*Exercício 3: Criar um Trigger (BEFORE INSERT em 
itens_nfv) que impeça a inserção de um item de 
venda caso a quantidade solicitada seja maior que 
o estoque atual do produto na tabela produtos, 
gerando um erro com SIGNAL SQLSTATE '45000'. 
Esse erro é o recurso do MySQL usado dentro de 
Triggers para disparar manualmente um erro e abortar 
a operação quando uma regra de negócio é violada
Em seguida, teste tentando inserir uma quantidade 
acima do estoque do produto 31.*/

DELIMITER //
DROP TRIGGER IF EXISTS tr_valida_estoque_venda //
CREATE TRIGGER tr_valida_estoque_venda
BEFORE INSERT ON itens_nfv
FOR EACH ROW
BEGIN
    DECLARE v_estoque_atual INT;

    SELECT estoque INTO v_estoque_atual
    FROM produtos
    WHERE id_produto = NEW.id_produto;

    IF NEW.quantidade > v_estoque_atual THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantidade solicitada maior que o estoque disponivel.';
    END IF;
END
//
DELIMITER ;

/*Este comando irá disparar o Trigger 
tr_valida_estoque_venda e bloquear a inserção*/

INSERT INTO itens_nfv 
(id_nfv, id_produto, quantidade, venda)
VALUES 
(23, 31, 10, 168.00);

/*=============================================*/

/*Exercício 4: Criar um Trigger (AFTER UPDATE em 
produtos) que registre na tabela log_alteracao_precos 
o id_produto, o preço de venda antigo (OLD.venda), 
o novo preço de venda (NEW.venda) e a data/hora 
da alteração (NOW()) sempre que o campo venda for 
modificado. Em seguida, altere o preço de venda de 
um produto para testar.*/

DELIMITER //
DROP TRIGGER IF EXISTS tr_audita_preco_venda //
CREATE TRIGGER tr_audita_preco_venda
AFTER UPDATE ON produtos
FOR EACH ROW
BEGIN
    IF OLD.venda <> NEW.venda THEN
        INSERT INTO log_alteracao_precos 
        (id_produto, preco_venda_antigo, preco_venda_novo, data_alteracao)
        VALUES 
        (NEW.id_produto, OLD.venda, NEW.venda, NOW());
    END IF;
END
//
DELIMITER ;

/*Essa atualização irá disparar o Trigger 
tr_audita_preco_venda e gravar o histórico*/

/* Evento */
UPDATE produtos SET venda = 179.00
WHERE id_produto = 31;

/*=============================================*/

/*Exercício 5: Criar um Trigger (BEFORE INSERT em 
produtos) que calcule automaticamente o valor de 
venda a partir de custo e lucro 
(NEW.custo + (NEW.custo * NEW.lucro / 100)) caso o 
usuário informe venda igual a 0 ou NULL. 
Em seguida, insira um novo produto com venda = 0 para testar.*/

DELIMITER //
DROP TRIGGER IF EXISTS tr_calcula_venda_produto //
CREATE TRIGGER tr_calcula_venda_produto
BEFORE INSERT ON produtos
FOR EACH ROW
BEGIN
    IF NEW.venda IS NULL OR NEW.venda = 0 THEN
        SET NEW.venda = NEW.custo + (NEW.custo * NEW.lucro / 100);
    END IF;
END
//
DELIMITER ;

/*O Trigger será disparado e calculará o valor 
de venda (250.00) antes da inserção*/

/* Evento */
INSERT INTO produtos 
(descritivo, custo, lucro, venda, estoque, id_categoria)
VALUES 
('Mousepad Gamer XXL', 200.00, 25, 0.00, 30, 4);

/*=============================================*/

/*Exercício 6: Criar um Trigger (BEFORE DELETE em 
fornecedores) que verifique se existe alguma nota 
fiscal em nf_compras vinculada ao id_fornecedor 
que está sendo excluído (OLD.id_fornecedor). Caso 
exista, bloqueie a exclusão com 
SIGNAL SQLSTATE '45000'. 
Em seguida, teste tentando excluir o fornecedor 1.*/

DELIMITER //
DROP TRIGGER IF EXISTS tr_bloqueia_exclusao_fornecedor //
CREATE TRIGGER tr_bloqueia_exclusao_fornecedor
BEFORE DELETE ON fornecedores
FOR EACH ROW
BEGIN
    IF (OLD.id_fornecedor IN (SELECT DISTINCT(id_fornecedor) FROM nf_compras)) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Nao e permitido excluir fornecedor com notas de compra vinculadas.';
    END IF;
END
//
DELIMITER ;

/*Este comando irá disparar o Trigger 
tr_bloqueia_exclusao_fornecedor e impedir a exclusão*/

/* Evento (fornecedor 1 possui compras na tabela nf_compras) */
DELETE FROM fornecedores WHERE id_fornecedor = 1;

/*=============================================*/

/*Exercício 7: Criar um Trigger (BEFORE UPDATE em 
vendedores) que impeça que o salario_fixo de um 
vendedor seja reduzido 
(NEW.salario_fixo < OLD.salario_fixo), disparando 
um erro com SIGNAL SQLSTATE '45000' caso ocorra 
redução. Em seguida, teste tentando diminuir o 
salario_fixo do vendedor 12.*/

DELIMITER //
DROP TRIGGER IF EXISTS tr_impede_reducao_salario //
CREATE TRIGGER tr_impede_reducao_salario
BEFORE UPDATE ON vendedores
FOR EACH ROW
BEGIN
    IF NEW.salario_fixo < OLD.salario_fixo THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Reducao de salario_fixo nao permitida.';
    END IF;
END
//
DELIMITER ;

/*Este comando irá disparar o Trigger 
tr_impede_reducao_salario e bloquear a atualização*/

/* Evento (vendedor 12 possui salario_fixo = 1000.00) */
UPDATE vendedores SET salario_fixo = 900.00
WHERE id_vendedor = 12;
