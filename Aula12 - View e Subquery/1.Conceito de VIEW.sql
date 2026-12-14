#===========================================#
#         Views (Visões) em SQL             #
#===========================================#

/* 1. Conceito: O que é uma View?

Uma View é essencialmente uma consulta SELECT 
que fica armazenada no banco de dados com um 
nome específico. Quando você a consulta, o 
banco executa o comando original e apresenta 
os dados como se fossem uma tabela real.

Virtualidade:Não ocupa espaço físico com dados, 
apenas armazena o script.

Praticidade: Evita ter que escrever join´s 
complexos repetidamente.*/

/*Criar uma VIEW*/
CREATE OR REPLACE VIEW nome AS
    SELECT
    FROM 
    WHERE
    GROUP BY
    HAVING
    ORDER BY .....;

/*Apagar uma VIEW*/

DROP VIEW nome;

/* 2. Exemplos */

/*Exemplo1:Criar uma visão para listar apenas 
os produtos com quantidade em estoque abaixo 
de 100 unidades (vw_estoque_baixo).*/
Produto   Estoque   Categoria
CREATE OR REPLACE VIEW vw_estoque_baixo AS
    SELECT p.descritivo "Produto", p.estoque "Estoque", c.descritivo "Categoria"
    FROM produtos p inner join categorias c
    on (p.id_categoria=c.id_categoria)
    WHERE p.estoque < 100

/* Testando a visão: */
SELECT * FROM vw_estoque_baixo;
SHOW CREATE VIEW vw_estoque_baixo;



/*Exemplo2:Criar uma visão chamada vw_rel_vendas  
que mostre as notas fiscais de venda e os seus 
clientes. Formatar a data de emissao e o valor 
total.*/
Nro_NFV   Emissao   Cliente   Valor_Total
CREATE OR REPLACE VIEW vw_rel_vendas AS
SELECT nf.id_nfv AS Nro_NFV,
       DATE_FORMAT(nf.emissao, '%d/%m/%Y') AS Emissao,
       c.nome AS Cliente,
       CONCAT('R$ ', FORMAT(nf.valor, 2, 'pt_BR')) AS Valor_Total
FROM nf_vendas nf INNER JOIN clientes c
ON (nf.id_cliente = c.id_cliente;)

/* Testando a visão: */
SELECT * FROM vw_rel_vendas;

/*============== Exercícios =============*/

/*Exercício 1: Criar uma View chamada 
vw_contato_fornecedores que liste a Razão Social
do fornecedor, seu e-mail e a quantidade total 
de notas de compras registradas para o mesmo.*/
Fornecedor   e_mail    Total_Notas

CREATE OR REPLACE VIEW vw_contato_fornecedores AS
SELECT f.razao_social AS Fornecedor,
       f.e_mail AS e_mail,
       COUNT(nfc.id_nfc) AS Total_Notas
FROM fornecedores f
LEFT JOIN nf_compras nfc
    ON f.id_fornecedor = nfc.id_fornecedor
GROUP BY f.id_fornecedor, f.razao_social, f.e_mail;

# teste #
SELECT * FROM vw_contato_fornecedores;


/*Exercício 2: Criar uma View chamada 
vw_ranking_vendedores que exiba o nome do 
vendedor, seu salário fixo e o valor total 
vendido por ele.*/
Vendedor   Salario_Fixo   Total_Vendido

CREATE OR REPLACE VIEW vw_ranking_vendedores AS
SELECT v.nome AS Vendedor,
       v.salario_fixo AS Salario_Fixo,
       IFNULL(SUM(nf.valor), 0) AS Total_Vendido
FROM vendedores v
LEFT JOIN nf_vendas nf
    ON v.id_vendedor = nf.id_vendedor
GROUP BY v.id_vendedor, v.nome, v.salario_fixo;

# teste #
SELECT * FROM vw_ranking_vendedores;

/*Exercício 3: Criar uma View chamada 
vw_vendas_por_categoria que liste o descritivo 
da categoria de produto e a quantidade total de
itens vendidos daquela categoria.*/
Categoria   Total_Itens_Vendidos

CREATE OR REPLACE VIEW vw_vendas_por_categoria AS
SELECT c.descritivo AS Categoria,
       IFNULL(SUM(inf.quantidade), 0) AS Total_Itens_Vendidos
FROM categorias c
LEFT JOIN produtos p
    ON c.id_categoria = p.id_categoria
LEFT JOIN itens_nfv inf
    ON p.id_produto = inf.id_produto
GROUP BY c.id_categoria, c.descritivo;

# teste #
SELECT * FROM vw_vendas_por_categoria;