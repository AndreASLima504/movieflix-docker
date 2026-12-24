
-- ==========================================
-- MOVIEFLIX - DADOS INICIAIS
-- PostgreSQL 16
-- ==========================================

-- USUARIOS
INSERT INTO usuario (id, nome, email, senha) VALUES
(1, 'Lucas Ferreira', 'lucas@email.com', '$2a$10$senha_hash_ficticia_001'),
(2, 'Mariana Costa', 'mariana@email.com', '$2a$10$senha_hash_ficticia_002'),
(3, 'Pedro Almeida', 'pedro@email.com', '$2a$10$senha_hash_ficticia_003'),
(4, 'Ana Beatriz', 'ana@email.com', '$2a$10$senha_hash_ficticia_004'),
(5, 'Gabriel Santos', 'gabriel@email.com', '$2a$10$senha_hash_ficticia_005'),
(6, 'Juliana Oliveira', 'juliana@email.com', '$2a$10$senha_hash_ficticia_006'),
(7, 'Rafael Lima', 'rafael@email.com', '$2a$10$senha_hash_ficticia_007'),
(8, 'Camila Rodrigues', 'camila@email.com', '$2a$10$senha_hash_ficticia_008');


-- ==========================================
-- FILMES
-- ==========================================

INSERT INTO filme (id, titulo, genero, ano) VALUES
(1, 'Duna: Parte Dois', 'Ficção Científica', 2024),
(2, 'Divertida Mente 2', 'Animação', 2024),
(3, 'Deadpool & Wolverine', 'Ação', 2024),
(4, 'Ainda Estou Aqui', 'Drama', 2024),
(5, 'Oppenheimer', 'Drama', 2023),
(6, 'Godzilla Minus One', 'Ficção Científica', 2023),
(7, 'A Substância', 'Terror', 2024),
(8, 'Superman', 'Ação', 2025),
(9, 'Quarteto Fantástico: Primeiros Passos', 'Ação', 2025),
(10, 'Minecraft: O Filme', 'Aventura', 2025),
(11, 'Pecadores', 'Terror', 2025),
(12, 'F1: O Filme', 'Drama', 2025);


-- ==========================================
-- RESENHAS
-- ==========================================

INSERT INTO resenha
(id, descricao, nota, data, filme_id, usuario_id)
VALUES

(1, 'Excelente construção de mundo e fotografia.', 9.5, '2025-01-10', 1, 1),
(2, 'Visual impressionante, mas achei o ritmo lento.', 8.0, '2025-01-12', 1, 2),
(3, 'Uma das melhores animações recentes.', 9.0, '2025-02-05', 2, 3),
(4, 'Muito divertido e emocionante.', 9.5, '2025-02-07', 2, 4),
(5, 'Diversão descompromissada e muita ação.', 8.5, '2025-03-15', 3, 5),
(6, 'Esperava mais do roteiro.', 7.0, '2025-03-18', 3, 6),
(7, 'Uma obra emocionante e necessária.', 10.0, '2025-04-02', 4, 7),
(8, 'Atuação extraordinária.', 9.5, '2025-04-04', 4, 8),
(9, 'Direção e fotografia impecáveis.', 9.5, '2025-05-10', 5, 1),
(10, 'Um pouco longo, mas muito interessante.', 8.5, '2025-05-12', 5, 3),
(11, 'Surpreendentemente emocionante.', 9.0, '2025-06-20', 6, 2),
(12, 'Ótimo filme de monstros.', 8.5, '2025-06-22', 6, 5),
(13, 'Perturbador e extremamente criativo.', 9.0, '2025-07-10', 7, 4),
(14, 'Não é para qualquer público.', 8.0, '2025-07-12', 7, 6),
(15, 'Uma nova abordagem interessante para o personagem.', 8.5, '2025-08-01', 8, 1),
(16, 'Gostei bastante da proposta.', 9.0, '2025-08-03', 8, 7),
(17, 'Uma aventura divertida.', 8.0, '2025-09-05', 9, 2),
(18, 'Visual muito bonito.', 8.5, '2025-09-07', 9, 8),
(19, 'Divertido para assistir com amigos.', 7.5, '2025-10-12', 10, 3),
(20, 'Uma adaptação melhor do que esperava.', 8.0, '2025-10-14', 10, 5),
(21, 'Excelente atmosfera e trilha sonora.', 9.5, '2025-11-02', 11, 4),
(22, 'Um dos melhores filmes de terror que vi.', 10.0, '2025-11-04', 11, 6),
(23, 'Uma experiência cinematográfica incrível.', 9.0, '2025-12-01', 12, 7),
(24, 'Ótimas cenas de corrida.', 9.5, '2025-12-03', 12, 8);


-- ==========================================
-- AJUSTAR SEQUENCIAS DOS IDS
-- ==========================================

SELECT setval(
    pg_get_serial_sequence('usuario', 'id'),
    (SELECT MAX(id) FROM usuario)
);

SELECT setval(
    pg_get_serial_sequence('filme', 'id'),
    (SELECT MAX(id) FROM filme)
);

SELECT setval(
    pg_get_serial_sequence('resenha', 'id'),
    (SELECT MAX(id) FROM resenha)
);
