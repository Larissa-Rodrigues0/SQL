#=============================================#
#      Subqueries (Subconsultas)              #                  
#=============================================#

/*Conceito: O que é uma Subquery?
Uma subquery é basicamente uma consulta SELECT
dentro de outra consulta. Imagine que você 
precisa responder a uma pergunta para a qual 
não tem o dado imediato (ex: "Quais produtos 
custam mais que a média?"). 
Primeiro, você descobre a média (Subquery) 
e depois filtra os produtos com valor acima 
dela (Query Principal).*/

/*Características principais:
* Sempre delimitada por parênteses ().
* Pode ser usada no WHERE, FROM ou no SELECT.
* É executada antes da consulta principal.
*/

/*Exemplo 1: Listar todos os produtos que 
possuem preço de venda acima do preço médio de
venda de todos os produtos cadastrados.*/
Código   Produto   Preco_Venda

SELECT p.id_produto AS Código,
       p.descritivo AS Produto,
       p.venda AS Preco_Venda
FROM produtos p
WHERE p.venda > (
    SELECT AVG(venda)
    FROM produtos
);

# Consulta principal #

# Subquery #

/*Exercício2:Exiba o código, o descritivo e o 
preço de venda dos produtos cujo preço seja 
superior à média de preço de venda de todos os 
produtos cadastrados na empresa.
*/
Código   Produto   Preco_Venda

SELECT p.id_produto AS Código,
       p.descritivo AS Produto,
       p.venda AS Preco_Venda
FROM produtos p
WHERE p.venda > (
    SELECT AVG(venda)
    FROM produtos
);

# Consulta principal #

# Subquery #

/*Exemplo 3: Listar todos os clientes que nunca 
realizaram nenhuma compra(não possuem nota fiscal
de venda emitida).*/
Nome_Cliente    Sexo    Data_Nascimento

SELECT c.nome AS Nome_Cliente,
       c.sexo AS Sexo,
       c.datan AS Data_Nascimento
FROM clientes c
WHERE c.id_cliente NOT IN (
    SELECT DISTINCT id_cliente
    FROM nf_vendas
);

# consulta principal #

# Subquery #


/*============== Exercícios =============*/

/*Exercício 1: Listar os vendedores cujo 
faturamento total em vendas (soma de todas as 
suas notas de venda) seja maior do que a média 
de valor de todas as notas de venda emitidas 
pela empresa.*/
Vendedor  Comissao_Perc  Total_Vendido

SELECT v.nome AS Vendedor,
       v.comissao AS Comissao_Perc,
       SUM(nf.valor) AS Total_Vendido
FROM vendedores v
INNER JOIN nf_vendas nf
    ON v.id_vendedor = nf.id_vendedor
GROUP BY v.id_vendedor, v.nome, v.comissao
HAVING SUM(nf.valor) > (
    SELECT AVG(valor)
    FROM nf_vendas
);

select v.nome "Vendedor", v.comissao "Comissao_Perc",  sum(nf.valor) "Total_Vendido"
from vendedores v inner join nf_vendas nf
    ON (v.id_vendedor = nf.id_vendedor)
group by v.nome, v.comissao
having sum(nf.valor) > (select avg(valor) from nf_vendas )
    

# Consulta principal #

# Subquery #


/*Exercício 2: Exiba o nome do vendedor e sua 
comissão, mas apenas para aqueles cujo 
faturamento total de vendas foi maior do que 
o faturamento total em vendas do vendedor 
"Gilmar Cação" (id_vendedor=1).*/
Vendedor   Comissao_Perc   Total_Vendido

select v.nome "Vendedor", v.comissao "Comissao_Perc", sum(valor) "Total_Vendido"
from vendedores v inner join nf_vendas nf
    ON (v.id_vendedor = nf.id_vendedor)
group by v.id_vendedor
having sum(valor) > (select sum(valor) from nf_vendas where id_vendedor = 1)


SELECT v.nome AS Vendedor,
       v.comissao AS Comissao_Perc,
       SUM(nf.valor) AS Total_Vendido
FROM vendedores v
INNER JOIN nf_vendas nf
    ON v.id_vendedor = nf.id_vendedor
GROUP BY v.id_vendedor, v.nome, v.comissao
HAVING SUM(nf.valor) > (
    SELECT SUM(valor)
    FROM nf_vendas
    WHERE id_vendedor = 1
);

# Consulta principal #

# Subquery #

/*Exercício 3: Gere um relatório que mostre a 
descrição do produto e a quantidade total de 
unidades vendidas. O relatório deve listar 
apenas os produtos que tiveram uma quantidade 
total de vendas maior ou igual à quantidade 
total vendida do produto "HD Externo 1TB" 
(id_produto=2).*/
Produto    Qtd_Total_Vendida

select p.descritivo "Produto", sum(i.quantidade) "Qtd_Total_Vendida"
from produtos p inner join itens_nfc i
on (p.id_produto=i.id_produto)
group by p.id_produto
having sum(i.quantidade) >= (select sum(quantidade) from itens_nfc where id_produto =2)

SELECT p.descritivo AS Produto,
       SUM(inf.quantidade) AS Qtd_Total_Vendida
FROM produtos p 
INNER JOIN itens_nfv inf
    ON p.id_produto = inf.id_produto
GROUP BY p.id_produto, p.descritivo
HAVING SUM(inf.quantidade) >= (
    SELECT SUM(quantidade)
    FROM itens_nfv
    WHERE id_produto = 2
);

# Consulta principal #

# Subquery #
