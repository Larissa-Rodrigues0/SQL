#============================================#
### Lista de Exercícios: Stored Procedures ###
#============================================#
#Banco de Dados: empresa_sa

/*Exercício1: Criar uma procedure que liste 
todos os produtos de uma determinada categoria 
informada pelo usuário.
Parâmetro: id da categoria.
Obs: A procedure deverá verificar:
a) Se a categoria existe. Caso contrário, 
reportar mensagem.
b) Se existem produtos cadastrados naquela 
categoria. Caso contrário,reportar mensagem. */
Codigo  Categoria  Produto

DELIMITER //
DROP PROCEDURE IF EXISTS listar_produto_categoria //

CREATE PROCEDURE listar_produto_categoria (IN p_id_categoria INT)
BEGIN
    DECLARE v_categoria VARCHAR(40);
    DECLARE v_qtd_produtos INT;

    SELECT descritivo
    INTO v_categoria
    FROM categorias
    WHERE id_categoria = p_id_categoria;

    IF v_categoria IS NULL THEN
        SELECT 'Categoria não cadastrada!' AS Mensagem;
    ELSE
        SELECT COUNT(*)
        INTO v_qtd_produtos
        FROM produtos
        WHERE id_categoria = p_id_categoria;

        IF v_qtd_produtos = 0 THEN
            SELECT 'Não existem produtos cadastrados nessa categoria!' AS Mensagem;
        ELSE
            SELECT c.id_categoria "Codigo",
                   c.descritivo "Categoria",
                   p.descritivo "Produto"
            FROM categorias c
            INNER JOIN produtos p
                ON (c.id_categoria = p.id_categoria)
            WHERE c.id_categoria = p_id_categoria;
        END IF;
    END IF;
END //
DELIMITER ;



/*Exercício2: Criar uma procedure que liste os 
detalhes de uma venda específica (Itens da NF).
Parâmetro: Número da Nota Fiscal de Venda 
(id_nfv).*/
Nome_Produto  Quantidade  Valor_Unit  SubTotal
SubTotal = Quantidade  X Valor_Unit

DELIMITER //
DROP PROCEDURE IF EXISTS listar_venda //
CREATE PROCEDURE listar_venda (IN num_nfv INT)
BEGIN
    SELECT p.descritivo "Nome_Produto",
           inf.quantidade "Quantidade",
           inf.venda "Valor_Unit",
           (inf.quantidade * inf.venda) "SubTotal"
    FROM itens_nfv inf
    INNER JOIN produtos p
        ON (inf.id_produto = p.id_produto)
    WHERE inf.id_nfv = num_nfv;
END //
DELIMITER ;


/*Exercício3: Criar uma procedure que aplique 
um reajuste percentual no preço de venda de 
todos os produtos de uma categoria.
Parâmetros: id da categoria e o valor do 
aumento (ex: 10 para 10%). */

DELIMITER //
DROP PROCEDURE IF EXISTS reajuste_preco_categoria //
CREATE PROCEDURE reajuste_preco_categoria (IN p_id_categoria INT, IN porcent INT)
BEGIN
    DECLARE v_categoria VARCHAR(40);

    SELECT descritivo
    INTO v_categoria
    FROM categorias
    WHERE id_categoria = p_id_categoria;

    IF v_categoria IS NULL THEN
        SELECT 'Essa categoria não existe' AS Mensagem;
    ELSE
        UPDATE produtos
        SET venda = venda + (venda * (porcent / 100))
        WHERE id_categoria = p_id_categoria;
    END IF;
END //
DELIMITER ;



/*Exercício4: Criar uma procedure para consultar 
o histórico de compras realizadas com um 
determinado fornecedor pelo nome.
Obs: Caso o fornecedor não seja encontrado, 
exibir mensagem de alerta. */
Fornecedor   Nro_Nota   Emissão

DELIMITER //
DROP PROCEDURE IF EXISTS historico_fornecedor //
CREATE PROCEDURE historico_fornecedor (IN p_nome_fornecedor VARCHAR(80))
BEGIN
	DECLARE fornecedor VARCHAR(80);

    SELECT razao_social
    INTO fornecedor
    FROM fornecedores
    WHERE razao_social = p_nome_fornecedor
    LIMIT 1;
    
		if fornecedor is null then 
			select "Fornecedor não existe" as Mensagem;
		else
			SELECT f.razao_social "Fornecedor",
               nfc.id_nfc "Nro_Nota",
               nfc.emissao "Emissão"
			FROM nf_compras nfc INNER JOIN fornecedores f
				ON (nfc.id_fornecedor = f.id_fornecedor)
			WHERE f.razao_social = fornecedor;
		end if;
END //
DELIMITER ;