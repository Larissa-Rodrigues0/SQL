## Questão 1
CREATE OR REPLACE VIEW categoria_emprestados AS
SELECT  c.id_categoria "Codigo_Categoria",
	c.descritivo "Categoria",
	IFNULL(SUM(ie.quantidade),0) "Exemplares_Emprestados",
	COUNT(DISTINCT l.titulo) "Titulos_emprestados_por_categoria"
FROM livros l RIGHT JOIN categorias c
ON (l.id_categoria_fk=c.id_categoria)
LEFT JOIN itens_emprestimos ie
ON (l.id_livro=ie.id_livro_fk)
GROUP BY c.id_categoria
HAVING SUM(ie.quantidade) > 5
ORDER BY SUM(ie.quantidade) DESC;

#comando select
SELECT * FROM categoria_emprestados;



## Questão 2
SELECT  a.id_aluno "Código_ALuno",
	a.nome "Aluno",
	c.nome "Curso",
	CONCAT('R$ ', FORMAT(SUM(e.valor_multa), 2, 'de_DE')) "Valor_Multa"
FROM alunos a INNER JOIN emprestimos e
ON (a.id_aluno=e.id_aluno_fk)
INNER JOIN cursos c
ON (a.id_curso_fk=c.id_curso)
GROUP BY a.nome
HAVING SUM(e.valor_multa) > (SELECT AVG(valor_multa) FROM emprestimos WHERE valor_multa > 0)
ORDER BY SUM(e.valor_multa) DESC



# Questão 3
DELIMITER //
DROP PROCEDURE IF EXISTS pesquisa_por_categoria //
CREATE PROCEDURE pesquisa_por_categoria (IN cod_categoria INT)
BEGIN
	IF (cod_categoria IN (SELECT id_categoria FROM categorias)) THEN
		IF (cod_categoria IN (SELECT id_categoria_fk FROM livros)) THEN
			SELECT  l.id_livro "Código_Livro",
				l.titulo "Titulo",
				l.estoque_disponivel "Estoque_Disponivel",
				e.razao_social "Razão_Social_Editora"
			FROM livros l INNER JOIN editoras e
			ON (l.id_editora_fk=e.id_editora)
			WHERE l.id_categoria_fk = cod_categoria;
		ELSE
			SELECT CONCAT("Não existem livros cadastrados para essa categoria!") AS msg;
		END IF;
	ELSE
		SELECT CONCAT("Categoria não cadastrada!") AS msg;
	END IF;
END
//
DELIMITER ;

#comandos call
CALL pesquisa_por_categoria(1);
CALL pesquisa_por_categoria(7);



## Qestão 4
DELIMITER //
DROP TRIGGER IF EXISTS  valida_estoque_livro //
CREATE TRIGGER valida_estoque_livro
BEFORE INSERT ON itens_emprestimos
FOR EACH ROW
BEGIN
    DECLARE estoque_atual INT;
    SELECT estoque_disponivel INTO estoque_atual
    FROM livros
    WHERE id_livro = NEW.id_livro_fk;

    IF NEW.quantidade > estoque_atual THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Estoque insuficiente para realizar o empréstimo deste livro!';
    END IF;
END
//
DELIMITER ;

## Comando insert

INSERT INTO itens_emprestimos 
(quantidade, id_emprestimo_fk, id_livro_fk)
VALUES 
(2, 3, 12);

INSERT INTO itens_emprestimos 
(quantidade, id_emprestimo_fk, id_livro_fk)
VALUES 
(2, 3, 4);
