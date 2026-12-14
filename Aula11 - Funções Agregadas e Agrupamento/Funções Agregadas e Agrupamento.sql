#=========================================#
#        Comandos DML - SELECT            #
#    Funções agregadas e Agrupamento      #
#      Banco: Gestão de Eventos           #
#=========================================#
#=============================#
#      Funções Agregadas     ##
#=============================#

/*São funções que realizam um cálculo em um 
conjunto de valores e retornam um único valor. 
Elas operam sobre colunas.*/

COUNT()-/*Conta o número de linhas(registros).*/

/*Exem1:Contar o número total de participantes 
cadastrados*/
Número_total_participantes
select count(*) as "Número_total_participantes" from participantes 


/*Exem2: Contar o número total de eventos 
cadastrados*/
Número_total_eventos
select count(*) as "Número_total_eventos" from eventos ;


#Exer1: Contar o nro de palestrantes que
#possuem as especialidades 1 e 4. 
select count(*) as "Número_palestrantes_1a4" from palestrantes where  id_especialidade_fk in (1,4);


SUM():/*Calcula a soma total dos valores em  uma coluna numérica*/

/*Exem3: Calcular o valor total de todos 
os ingressos de eventos cadastrados.*/
# Valor_total_ingressos
select sum(valor_ingresso) as "Valor_total_ingressos" from eventos;


AVG() - /*Calcula a média dos valores em uma 
coluna numérica.*/

/*Exem4:Calcular o valor médio dos ingressos.*/
Valor_médio_Ingressos
select avg(valor_ingresso) as "Valor_médio_Ingressos" from eventos;


MIN() e MAX() - /*Retorna o valor mínimo e 
máximo de uma coluna(números,datas e strings).*/

/*Exem5: Qual o valor do ingresso mais caro e 
do mais barato (dos eventos pagos)?*/
Ingresso_mais_caro	Ingresso_mais_barato
#select min(valor_ingresso) "Ingresso_mais_barato", max(valor_ingresso) "Ingresso_mais_caro" from eventos
SELECT nome, valor_ingresso
FROM eventos
WHERE valor_ingresso = (SELECT MIN(valor_ingresso) FROM eventos WHERE valor_ingresso > 0)
   or valor_ingresso = (SELECT MAX(valor_ingresso) FROM eventos WHERE valor_ingresso > 0);


/*Exem6:Qual a data do evento mais antigo e 
do mais futuro no sistema?*/
Evento_mais_antigo  Evento_mais_futuro
select nome "Nome_Evento", datae "Data_Evento" from eventos where datae = (select min(datae) from eventos) or datae = (select max(datae) from eventos)



##============= Exercício=================## 

/*Exer1: Calcule quantos palestrantes estão 
vinculados à especialidade de "Suporte Técnico" 
cujo id é igual a 4.*/
Nro_Palestrantes
select count(*) from palestrantes where id_especialidade_fk = 4;


/*Exer2: Calcule o custo total, o número total 
de eventos e o valor médio dos ingressos para os 
eventos realizados em "São Carlos" que 
custam menos de R$ 100,00.*/
Total_Ingressos  Nro_Ingressos  Media_ingressos
select sum(valor_ingresso) "Total_Ingressos", count(*) "Nro_Ingressos", avg(valor_ingresso) "Media_ingressos" 
from eventos where cidade = "São Carlos" and valor_ingresso < 100;

#======================================#
##      GROUP BY : Agrupamento        ## 
#======================================#

/*Divide as linhas retornadas pela cláusula 
SELECT em grupos, baseando-se nos valores de 
uma ou mais colunas. A função agregada então 
opera dentro de cada grupo.

Sintaxe */
SELECT coluna_agrupadora, 
       Funcao_Agregada(coluna)
FROM tabela
WHERE condicao_filtro
GROUP BY coluna_agrupadora
ORDER BY....

/*Exem1:Contar o número de eventos agrupados 
por cidade.*/
Cidade	 Nro_Eventos
select cidade "Cidade", count(*) "Nro_Eventos" from eventos group by cidade 


/*Exem2:Listar o nome de cada palestrante e
quantos eventos ele possui vinculados.*/
Nome_Palestrante    Nro_Eventos
select  p.nome "Nome_Palestrante", count(distinct ep.id_evento_fk) "Nro_Eventos"
from eventos_palestrantes ep inner join palestrantes p 
on (ep.id_palestrante_fk=p.id_palestrante)
group by p.nome


/*Exem3:Para cada especialidade, calcule 
quantos palestrantes pertencem a ela.*/
Especialidade 	  Nro_Palestrantes
select e.descritivo "Especialidade", count(*) "Nro_Palestrantes" 
from palestrantes p inner join especialidades e 
on (p.id_especialidade_fk=e.id_especialidade)
group by e.id_especialidade

/*Exem4:Para cada evento, calcule quantos 
participantes já se inscreveram no mesmo.*/
Evento     Nro_Participantes
select e.nome "Evento", count(*) "Nro_Participantes"
from eventos e inner join eventos_participantes ep
on (e.id_evento=ep.id_evento_fk)
group by e.id_evento

/*Exem5:Para cada participante, calcule 
quanto ele já "gastou" (considerando o valor 
do ingresso do evento).*/
Participante     Total_Gasto_Evento
select p.nome "Participante", sum(e.valor_ingresso) "Total_Gasto_Evento"
from participantes p inner join eventos_participantes ep
on (p.id_participante=ep.id_participante_fk)
inner join eventos e
on (ep.id_evento_fk=e.id_evento)
group by p.id_participante

##=============== Exercícios =================## 
 
/*Exer1:Para cada cidade, liste o nome da cidade
e o valor do ingresso mais caro e o mais barato 
oferecido na mesma. Ordene o resultado pelo 
ingresso mais caro de forma decrescente.*/
Cidade	Ingresso_Mais_caro  Ingresso_Mais_barato
select cidade "Cidade", MAX(valor_ingresso) "Ingresso_Mais_caro", min(valor_ingresso) "Ingresso_Mais_barato"
from eventos
group by cidade
order by max(valor_ingresso) desc


/*Exer2:Listar o descritivo de cada tipo de 
evento e a média de preço dos ingressos para 
cada um desses tipos. Formate a média como 
moeda brasileira e concatene com R$.*/
Tipo_Evento	Média_Ingresso
select t.descritivo "Tipo_Evento", CONCAT('R$ ', FORMAT(AVG(valor_ingresso), 2, 'pt_BR')) "Média_Ingresso"
from eventos e inner join tipos t
on (e.id_tipo_fk=t.id_tipo)
group by t.descritivo


/*Exer3:Identificar a demanda por especialidade.
Para cada especialidade de palestrante, conte 
quantos eventos diferentes já utilizaram 
palestrantes que possuem essa especialidade 
específica.*/
Especialidade 	  Nro_Eventos
select e.descritivo "Especialidade", count(ep.id_evento_fk) "Nro_Eventos"
from palestrantes p inner join eventos_palestrantes ep
on (p.id_palestrante=ep.id_palestrante_fk)
inner join especialidades e
on (p.id_especialidade_fk=e.id_especialidade)
group by especialidade


/*Exer4:Para cada evento, calcule o faturamento
bruto total (soma do valor dos ingressos) 
considerando apenas os participantes inscritos. 
Exiba o nome do evento e o faturamento,ordenando
do maior para o menor.*/
Nome_Evento	Faturamento
select e.nome "Nome_Evento", sum(valor_ingresso) "Faturamento"
from eventos e inner join eventos_participantes ep
on (e.id_evento=ep.id_evento_fk)
group by e.id_evento
order by sum(valor_ingresso) desc


#===========================================#
## HAVING:Condição para o que foi agrupado ## 
#===========================================#

/*Exem1:Listar apenas os tipos de eventos que 
possuem mais de 3 eventos cadastrados.*/
Código	   Tipo_Evento	Nro_Eventos
select t.id_tipo "Código",
       t.descritivo "Tipo_Evento",
       count(*) "Nro_Eventos"
from eventos e inner join tipos t
on (e.id_tipo_fk = t.id_tipo)
group by t.id_tipo, t.descritivo
having count(*) > 3;

/*Exem2:Contar o número de inscrições realizadas
em eventos após "2026-06-01", mas mostrar apenas
os eventos que possuem mais de 5 inscritos.*/
Evento    Data_Evento	Nro_Inscrições
select e.nome "Evento", e.datae "Data_Evento", count(ep.id_evento_fk) "Nro_Inscrições"
from eventos e inner join eventos_participantes ep
on (e.id_evento=ep.id_evento_fk)
where e.datae > "2026-06-01"
group by e.nome
having count(ep.id_evento_fk) > 5

##============= Exercícios =================## 

/*Exer1:Liste os eventos que custam mais de 
R$ 50,00 e que tiveram mais de 5 participantes 
inscritos.*/
Código	Evento 	Valor_Ingresso
select e.id_evento "Código", e.nome "Evento", e.valor_ingresso "Valor_Ingresso"
from eventos e inner join eventos_participantes ep
on (e.id_evento=ep.id_evento_fk)
where valor_ingresso > 50.00
group by e.nome
having count(ep.id_evento_fk) > 5

/*Exer2: Queremos identificar quais eventos 
foram mais lucrativos (Renda Total).Liste o 
nome do evento e o valor total acumulado, 
mostrando apenas os eventos cuja renda total 
(valor_ingresso * inscritos) é superior a 
R$ 500,00.
*/
Código	Evento  Valor_Ingresso Total_Inscritos   Renda_Total

select e.id_evento "Código", e.nome "Evento", e.valor_ingresso "Valor_Ingresso", count(ep.id_participante_fk) "Total_Inscritos", sum(e.valor_ingresso) "Renda_Total"
from eventos e inner join eventos_participantes ep
on (e.id_evento=ep.id_evento_fk)
group by e.id_evento, e.nome, e.valor_ingresso
having sum(e.valor_ingresso) > 500