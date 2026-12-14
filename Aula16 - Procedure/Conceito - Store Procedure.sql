/*=========================================
  Conceito de PROCEDURE (Stored Procedures) 
===========================================
- Programas armazenados no servidor.
- Pré-compilados.
- Chamados de forma explícita para executar 
  alguma lógica de manipulação de dados.
- Podendo retornar ou não algum valor.*/

#Sintaxe#

DELIMITER//
DROP PROCEDURE IF EXISTS nome //

CREATE PROCEDURE nome (param IN)
BEGIN
   *** corpo da PROCEDURE ***;
   ... querys.. ;
   SELECT * FROM tabela;
END
//
DELIMITER ;

#Executar uma procedure - Aplicação
CALL nome(parametros);

#Apagar uma procedure
DROP PROCEDURE IF EXISTS nome;
 
/*Exemplo 1:Criar uma query para montar uma 
tabela de preços de produtos:
opção1 (1): Listagem com o valor do custo
Codigo Descritivo  Custo        Venda
                   R$ 0.000,00  R$ 0.000,00
                   
opção2 (2): Listagem sem o valor do custo 
Codigo - Descritivo - Venda            */
                      R$ 0.000,00
DELIMITER //
DROP PROCEDURE IF EXISTS sp_tabela_precos //
CREATE PROCEDURE sp_tabela_precos(IN p_opcao INT)
BEGIN
    IF p_opcao = 1 THEN
        SELECT id_produto AS Codigo,
               descritivo AS Descritivo,
               CONCAT('R$ ', FORMAT(custo, 2, 'pt_BR')) AS Custo,
               CONCAT('R$ ', FORMAT(venda, 2, 'pt_BR')) AS Venda
        FROM produtos;
    ELSEIF p_opcao = 2 THEN
        SELECT CONCAT(id_produto, ' - ', descritivo, ' - ', CONCAT('R$ ', FORMAT(venda, 2, 'pt_BR'))) AS Produto_Preco
        FROM produtos;
    ELSE
        SELECT 'Opção inválida! Use 1 (com custo) ou 2 (sem custo).' AS Mensagem;
    END IF;
END //
DELIMITER ;

/*Exemplo2:Criar uma procedure para listar 
todas as informações dos clientes da empresa 
de acordo com o critério abaixo:
1.(NULL)....Listar todos os clientes.
2.(Codigo)..Listar somente o cliente 
especificado pelo usuario. */
Código   Nome   Sexo   data_Nascimento
                          dd/mm/aaaa
DELIMITER //
DROP PROCEDURE IF EXISTS sp_listar_clientes //
CREATE PROCEDURE sp_listar_clientes(IN p_id_cliente INT)
BEGIN
    IF p_id_cliente IS NULL THEN
        SELECT id_cliente AS Código,
               nome AS Nome,
               sexo AS Sexo,
               DATE_FORMAT(datan, '%d/%m/%Y') AS data_Nascimento
        FROM clientes;
    ELSE
        SELECT id_cliente AS Código,
               nome AS Nome,
               sexo AS Sexo,
               DATE_FORMAT(datan, '%d/%m/%Y') AS data_Nascimento
        FROM clientes
        WHERE id_cliente = p_id_cliente;
    END IF;
END //
DELIMITER ;

           
/*Exemplo 3:Criar uma procedure que liste o 
total vendido por um determinado vendedor e 
a comissão a ser recebida pelo mesmo.
Entrada: Codigo do vendedor

Obs:A procedure deverá verificar : 
a)Se o vendedor esta cadastrado.Caso contrário
deverá reportar uma mensagem para o usuário.
b)Se o vendedor não realizou vendas.Caso 
contrário deverá reportar uma mensagem para 
o usuário.
*/
Codigo   Nome    ValorTotal   ValorComissão
                 R$ 0.000,00  R$ 0.000,00
DELIMITER //
DROP PROCEDURE IF EXISTS sp_comissao_vendedor //
CREATE PROCEDURE sp_comissao_vendedor(IN p_id_vendedor INT)
BEGIN
    DECLARE v_nome VARCHAR(40);
    DECLARE v_perc_comissao INT;
    DECLARE v_total_vendido DECIMAL(10,2);

    SELECT nome, comissao
    INTO v_nome, v_perc_comissao
    FROM vendedores
    WHERE id_vendedor = p_id_vendedor;

    IF v_nome IS NULL THEN
        SELECT 'Vendedor não cadastrado!' AS Mensagem;
    ELSE
        SELECT SUM(valor)
        INTO v_total_vendido
        FROM nf_vendas
        WHERE id_vendedor = p_id_vendedor;

        IF v_total_vendido IS NULL THEN
            SELECT 'Vendedor não realizou vendas!' AS Mensagem;
        ELSE
            SELECT p_id_vendedor AS Codigo,
                   v_nome AS Nome,
                   CONCAT('R$ ', FORMAT(v_total_vendido, 2, 'pt_BR')) AS ValorTotal,
                   CONCAT('R$ ', FORMAT((v_total_vendido * v_perc_comissao) / 100, 2, 'pt_BR')) AS ValorComissão;
        END IF;
    END IF;
END //
DELIMITER ;

/*Exemplo 4:Criar uma procedure que liste 
todos as vendas realizadas no periodo 
informado pelo usuario.
Parâmetros de entrada:
datai - data inicial e dadaf - data final*/

NroNF   Valor        Emissao     Vendedor
        R$ 0.000,00  dd/mm/aaaa

DELIMITER //
DROP PROCEDURE IF EXISTS sp_vendas_periodo //
CREATE PROCEDURE sp_vendas_periodo(IN p_datai DATE, IN p_dataf DATE)
BEGIN
    SELECT nf.id_nfv AS NroNF,
           CONCAT('R$ ', FORMAT(nf.valor, 2, 'pt_BR')) AS Valor,
           DATE_FORMAT(nf.emissao, '%d/%m/%Y') AS Emissao,
           v.nome AS Vendedor
    FROM nf_vendas nf
    INNER JOIN vendedores v
        ON nf.id_vendedor = v.id_vendedor
    WHERE nf.emissao BETWEEN p_datai AND p_dataf;
END //
