INSERT INTO Autor (nome,nacionalidade) VALUES
('Machado de Assis', 'Brasileiro'),
('J.K. Rowling', 'Britanico'),
('Isaac Asimov', 'Russo_americano');

INSERT INTO Membro (nome,email,telefone) VALUES
('Simone Kikuti', 'simone.kikuti@email.com', '83-98888-7777'),
('Tarcisio jose', 'tarcisio.jose@email.com', '83-97777-8888');

INSERT INTO Livro (titulo,ano_publicacao,quantidade_estoque) VALUES
('Dom Casmurro', 1999, 5),
('Harry Poter e a Pedra Filosofal', 1997, 2),
('Eu Robô', 1957, 3);

INSERT INTO Livro_Autor(id_livro, id_autor) VALUES (1, 1);
INSERT INTO Livro_Autor(id_livro, id_autor) VALUES (2, 2);
INSERT INTO Livro_Autor(id_livro, id_autor) VALUES (3, 3);

INSERT INTO Emprestimo (id_livro, id_membro, data_emprestimo, data_devolucao_prevista) VALUES (1,1, '2025-11-01', '2025-11-15');

INSERT INTO Emprestimo (id_livro, id_membro, data_emprestimo, data_devolucao_prevista) VALUES (3,2, '2025-11-01', '2025-11-20');

