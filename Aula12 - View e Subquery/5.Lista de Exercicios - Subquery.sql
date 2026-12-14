#===========================================#
####      Exercícios : Subqueries         ###
#===========================================#
/*
Banco de Dados: empresa_sa
Assunto: Subqueries (WHERE, HAVING e SELECT)
*/

/*Exercício1:Liste o nome de todos os clientes
cadastrados e, em uma coluna calculada por 
subquery na cláusula SELECT, exiba o valor da 
última compra (maior id_nfv) realizada por cada 
cliente. Caso não tenha comprado, deve exibir 
0.
*/
Cliente   Sexo   Ultima_Compra_Valor
SELECT c.nome "Cliente",
       c.sexo "Sexo",
       IFNULL((
           SELECT nf.valor
           FROM nf_vendas nf
           WHERE nf.id_cliente = c.id_cliente
             AND nf.id_nfv = (
                 SELECT MAX(nf2.id_nfv)
                 FROM nf_vendas nf2
                 WHERE nf2.id_cliente = c.id_cliente
             )
       ), 0) "Ultima_Compra_Valor"
FROM clientes c;

SELECT c.nome "Cliente",
       c.sexo "Sexo",
       IFNULL((
           SELECT nf.valor
           FROM nf_vendas nf
           WHERE nf.id_cliente = c.id_cliente
           ORDER BY nf.id_nfv DESC
           LIMIT 1
       ), 0) "Ultima_Compra_Valor"
FROM clientes c;

/*Exercício2: Exiba o descritivo da forma de 
pagamento, e utilizando subqueries no SELECT, 
exiba o valor total gasto por mulheres nessa 
forma de pagamento, o valor total gasto por 
homens nessa mesma forma,  e o faturamento 
total geral apenas para essa forma de 
pagamento.
*/
Forma_Pag  Tot_Mulheres  Tot_Homens Tot_Geral
select fp.descritivo "Forma_Pag",
       (select sum(nf.valor)
        from nf_vendas nf
        where nf.id_fp = fp.id_fp
          and nf.id_cliente in (select id_cliente from clientes where sexo = "F")) "Tot_Mulheres",
       (select sum(nf.valor)
        from nf_vendas nf
        where nf.id_fp = fp.id_fp
          and nf.id_cliente in (select id_cliente from clientes where sexo = "M")) "Tot_Homens",
       (select sum(nf.valor)
        from nf_vendas nf
        where nf.id_fp = fp.id_fp) "Tot_Geral"
from forma_pagto fp;


/*Exercício3:Liste a razão social de cada 
fornecedor e, utilizando uma subquery na 
cláusula SELECT, mostre a diferença em R$ 
entre o total das notas de compra do fornecedor 
e o valor médio de todas as notas de compra 
da empresa.
*/
Fornecedor  Total_Comprado   Dif_da_Media_Geral

select f.razao_social "Fornecedor",
       ifnull(sum(nfc.valor), 0) "Total_Comprado",
       ifnull(sum(nfc.valor), 0) - (select avg(valor) from nf_compras) "Dif_da_Media_Geral"
from fornecedores f left join nf_compras nfc
on (f.id_fornecedor = nfc.id_fornecedor)
group by f.id_fornecedor, f.razao_social;


/*Exercício4:Listar os produtos que possuem 
margem de lucro em porcentagem acima da margem 
de lucro média de todos os produtos cadastrados.
*/
Código   Produto   Lucro_Percentual   Custo
select p.id_produto "Código",
       p.descritivo "Produto",
       p.lucro "Lucro_Percentual",
       p.custo "Custo"
from produtos p
where p.lucro > (select avg(lucro) from produtos);


/*Exercício5:Liste o código, o descritivo e 
o estoque dos produtos que possuem o maior 
custo unitário cadastrado na tabela produtos.
*/
Código   Produto   Estoque   Custo_Unitario
select p.id_produto "Código",
       p.descritivo "Produto",
       p.estoque "Estoque",
       p.custo "Custo_Unitario"
from produtos p
where p.custo = (select max(custo) from produtos);

/*Exercício6:Exiba os dados das notas fiscais 
de compra (Nro_NFC, Emissão e Valor) cujo 
fornecedor seja da categoria de e-mail 
'com.br' (e-mails corporativos nacionais).
*/
Nro_NFC   Emissao   Valor_Total   Fornecedor
select nfc.id_nfc "Nro_NFC",
       nfc.emissao "Emissao",
       nfc.valor "Valor_Total",
       f.razao_social "Fornecedor"
from nf_compras nfc inner join fornecedores f
on (nfc.id_fornecedor = f.id_fornecedor)
where f.id_fornecedor in (select id_fornecedor from fornecedores where e_mail like "%.com.br");

/*Exercício7:Listar as categorias que não 
possuem nenhum produto cadastrado ou cujos 
produtos cadastrados possuem estoque zero.
*/
Código_Cat   Categoria
select c.id_categoria "Código_Cat",
       c.descritivo "Categoria"
from categorias c
where c.id_categoria not in (select distinct id_categoria from produtos)
   or c.id_categoria in (select distinct id_categoria from produtos where estoque = 0);

/*Exercício8: Exiba o nome do cliente e o 
total gasto  em compras por ele, mas apenas 
para aqueles clientes cujo total gasto foi 
maior do que a média de gastos por cliente 
em notas de venda.
*/
Cliente   Total_Gasto
select c.nome "Cliente",
       sum(nf.valor) "Total_Gasto"
from clientes c inner join nf_vendas nf
on (c.id_cliente = nf.id_cliente)
group by c.id_cliente, c.nome
having sum(nf.valor) > (
    select avg(total_cliente)
    from (
        select sum(valor) as total_cliente
        from nf_vendas
        group by id_cliente
    ) as gastos_por_cliente
);

/*Exercício9:Liste os produtos (descritivo 
e preco de venda) que já foram vendidos em 
quantidade individual por item (quantidade 
na tabela itens_nfv) superior à quantidade 
vendida de qualquer item da Nota Fiscal de 
Venda nº 1.
*/
Produto   Preco_Venda   Qtd_Item_Vendida
select c.nome "Cliente",
       sum(nf.valor) "Total_Gasto"
from clientes c inner join nf_vendas nf
on (c.id_cliente = nf.id_cliente)
group by c.id_cliente, c.nome
having sum(nf.valor) > (
    select avg(total_cliente)
    from (
        select sum(valor) as total_cliente
        from nf_vendas
        group by id_cliente
    ) as gastos_por_cliente
);

/*Exercício10:Gere um relatório com o Nome 
do Vendedor e a Quantidade Total de Notas 
de Venda emitidas por ele. O relatório deve 
exibir apenas os vendedores que emitiram uma 
quantidade total de notas superior ou igual 
à quantidade total de notas emitidas pelo 
vendedor 'Fernando Tiosso' (id_vendedor=3).
*/
Vendedor   Qtd_Notas_Emitidas
select v.nome "Vendedor",
       count(nf.id_nfv) "Qtd_Notas_Emitidas"
from vendedores v inner join nf_vendas nf
on (v.id_vendedor = nf.id_vendedor)
group by v.id_vendedor, v.nome
having count(nf.id_nfv) >= (
    select count(*)
    from nf_vendas
    where id_vendedor = 3
);
