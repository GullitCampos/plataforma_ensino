USE atividade_final;

-- ========================================
-- USUÁRIOS
-- ========================================

INSERT INTO user (username, email, password_hash, name)
VALUES 
('admin', 'admin@email.com', '$2a$10$sF48IUaxZPxGjOCBoPCsgup5hNez.vs554Ac2OXVLO8vKIYElA.Ea', 'Administrador'),
('joao', 'joao@email.com', '$2a$10$sF48IUaxZPxGjOCBoPCsgup5hNez.vs554Ac2OXVLO8vKIYElA.Ea', 'João Silva'),
('maria', 'maria@email.com', '$2a$10$sF48IUaxZPxGjOCBoPCsgup5hNez.vs554Ac2OXVLO8vKIYElA.Ea', 'Maria Souza'),
('aluno1', 'aluno1@email.com', '$2a$10$sF48IUaxZPxGjOCBoPCsgup5hNez.vs554Ac2OXVLO8vKIYElA.Ea', 'Carlos Lima'),
('aluno2', 'aluno2@email.com', '$2a$10$sF48IUaxZPxGjOCBoPCsgup5hNez.vs554Ac2OXVLO8vKIYElA.Ea', 'Ana Costa');

-- ========================================
-- CATEGORIAS
-- ========================================

INSERT INTO category (category_id, name, description)
VALUES
('PROG', 'Programação', 'Cursos de desenvolvimento e linguagens de programação'),
('BD', 'Banco de Dados', 'Modelagem, SQL e administração de bancos'),
('WEB', 'Desenvolvimento Web', 'Front-end e Back-end moderno'),
('DS', 'Data Science', 'Análise de dados e aprendizado de máquina');

-- ========================================
-- CURSOS
-- ========================================

INSERT INTO course (instructor_id, title, description, category_id)
VALUES
(2, 'Java para Iniciantes', 'Aprenda Java do zero até orientação a objetos.', 'PROG'),
(2, 'Spring Boot Essencial', 'Criação de APIs REST com Spring Boot.', 'PROG'),
(3, 'MySQL Completo', 'Do básico ao avançado em banco de dados MySQL.', 'BD'),
(3, 'HTML, CSS e JavaScript', 'Fundamentos do desenvolvimento web.', 'WEB'),
(2, 'Introdução à Data Science', 'Primeiros passos em análise de dados.', 'DS');

-- ========================================
-- MATRÍCULAS
-- ========================================

INSERT INTO enrollment (course_id, user_id)
VALUES
(1, 4),
(2, 4),
(3, 5),
(4, 4),
(5, 5);

-- ========================================
-- LESSONS
-- ========================================

-- Curso 1 - Java para Iniciantes
INSERT INTO lesson (course_id, title, content, position)
VALUES
(1, 'Introdução ao Java', 'História e funcionamento da linguagem Java.', 1),
(1, 'Variáveis e Tipos Primitivos', 'Tipos básicos e declaração de variáveis.', 2),
(1, 'Estruturas de Controle', 'If, else, switch e loops.', 3),
(1, 'Orientação a Objetos', 'Classes, objetos e encapsulamento.', 4);

-- Curso 2 - Spring Boot
INSERT INTO lesson (course_id, title, content, position)
VALUES
(2, 'Introdução ao Spring', 'Conceitos do framework Spring.', 1),
(2, 'Criando uma API REST', 'Construindo endpoints REST.', 2),
(2, 'Integração com Banco de Dados', 'Conectando ao MySQL.', 3);

-- Curso 3 - MySQL
INSERT INTO lesson (course_id, title, content, position)
VALUES
(3, 'Introdução ao MySQL', 'O que é banco de dados relacional.', 1),
(3, 'Comandos SQL Básicos', 'SELECT, INSERT, UPDATE, DELETE.', 2),
(3, 'Joins e Relacionamentos', 'Relacionando tabelas.', 3);

-- Curso 4 - Web
INSERT INTO lesson (course_id, title, content, position)
VALUES
(4, 'Estrutura HTML', 'Tags principais e estrutura de página.', 1),
(4, 'Estilização com CSS', 'Cores, fontes e layout.', 2),
(4, 'Interatividade com JavaScript', 'Manipulação do DOM.', 3);

-- Curso 5 - Data Science
INSERT INTO lesson (course_id, title, content, position)
VALUES
(5, 'O que é Data Science?', 'Introdução ao mundo dos dados.', 1),
(5, 'Python para Dados', 'Bibliotecas como Pandas e NumPy.', 2),
(5, 'Visualização de Dados', 'Gráficos e dashboards.', 3);