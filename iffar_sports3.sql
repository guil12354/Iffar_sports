-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Tempo de geração: 03/12/2026 às 13:38
-- Versão do servidor: 10.11.19-MariaDB
-- Versão do PHP: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `iffar_sports3`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `atletas_equipe`
--

CREATE TABLE `atletas_equipe` (
  `id_atleta` int(11) NOT NULL,
  `id_equipe` int(11) NOT NULL,
  `nome` varchar(150) NOT NULL,
  `numero` smallint(5) UNSIGNED DEFAULT NULL,
  `posicao` varchar(80) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `equipes`
--

CREATE TABLE `equipes` (
  `id_equipe` int(11) NOT NULL,
  `id_esporte` int(11) NOT NULL,
  `nome` varchar(150) NOT NULL,
  `ano` smallint(5) UNSIGNED NOT NULL,
  `categoria` enum('masculino','feminino','misto') NOT NULL,
  `tecnico` varchar(150) DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `historico` text DEFAULT NULL,
  `status` enum('atual','historica') NOT NULL DEFAULT 'historica'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `equipes`
--

INSERT INTO `equipes` (`id_equipe`, `id_esporte`, `nome`, `ano`, `categoria`, `tecnico`, `foto`, `historico`, `status`) VALUES
(3, 2, 's', 2026, 'masculino', '', NULL, '<p><strong>aaaaaaaa</strong></p>', 'historica');

-- --------------------------------------------------------

--
-- Estrutura para tabela `equipes_galeria`
--

CREATE TABLE `equipes_galeria` (
  `id_foto` int(11) NOT NULL,
  `id_equipe` int(11) NOT NULL,
  `caminho` varchar(255) NOT NULL,
  `legenda` varchar(150) DEFAULT NULL,
  `ordem` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `esportes`
--

CREATE TABLE `esportes` (
  `id_esporte` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `imagem` varchar(255) DEFAULT NULL,
  `descricao` text DEFAULT NULL,
  `feminino_dias` varchar(100) DEFAULT NULL,
  `feminino_horario` varchar(50) DEFAULT NULL,
  `feminino_local` varchar(100) DEFAULT NULL,
  `feminino_professor` varchar(100) DEFAULT NULL,
  `masculino_dias` varchar(100) DEFAULT NULL,
  `masculino_horario` varchar(50) DEFAULT NULL,
  `masculino_local` varchar(100) DEFAULT NULL,
  `masculino_professor` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `esportes`
--

INSERT INTO `esportes` (`id_esporte`, `nome`, `imagem`, `descricao`, `feminino_dias`, `feminino_horario`, `feminino_local`, `feminino_professor`, `masculino_dias`, `masculino_horario`, `masculino_local`, `masculino_professor`) VALUES
(1, 'Handebol', 'img/esportes/6b04bb5e51100.png', '<p>Prática de Handebol para integração e desenvolvimento esportivo.</p>', 'Terças e Quintas', '18:00 - 19:30', 'Ginásio', 'Professor Fulano', 'Segundas e Quartas', '18:00 - 19:30', 'Ginásio', 'Professor Ciclano'),
(2, 'Basquete', 'img/esportes/6b1079e742503.jpg', '<p>Prática de <strong>Basquete</strong> para integração e desenvolvimento esportivo.</p>', 'a', '17:00 - 18:30', 'Ginásio', 'Professor Fulano', 'Terças e Quintas', '17:00 - 18:30', 'Ginásio', 'Professor Ciclano'),
(4, 'Voleibol', 'img/esportes/6b04baac52c3e.jpg', '<p>Prática de Voleibol para integração e desenvolvimento esportivo.</p>', 'a', '', 'a', 'a', 'a', 'a', 'a', 'a');

-- --------------------------------------------------------

--
-- Estrutura para tabela `esportes_galeria`
--

CREATE TABLE `esportes_galeria` (
  `id_foto` int(11) NOT NULL,
  `id_esporte` int(11) NOT NULL,
  `caminho` varchar(255) NOT NULL,
  `legenda` varchar(150) DEFAULT NULL,
  `ordem` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `noticias`
--

CREATE TABLE `noticias` (
  `id_noticia` int(11) NOT NULL,
  `titulo` varchar(200) NOT NULL,
  `resumo` text DEFAULT NULL,
  `descricao` text NOT NULL,
  `autor` varchar(100) DEFAULT NULL,
  `categoria` varchar(100) DEFAULT NULL,
  `imagem` varchar(255) DEFAULT NULL,
  `data_noticia` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `noticias`
--

INSERT INTO `noticias` (`id_noticia`, `titulo`, `resumo`, `descricao`, `autor`, `categoria`, `imagem`, `data_noticia`) VALUES
(14, 'a', 'a', 'a', 'Administrador', 'Eventos', '', '2026-10-16 18:51:07'),
(19, 'Campus sedia etapa local dos Jergs na modalidade atletismo', 'Na última quarta-feira dia, 9 de Setembro, o Campus Uruguaiana sediou a etapa local dos Jogos Escolares do Rio Grande do Sul (JERGS) na moda...', '<p>Na última <strong>quarta-feira</strong> dia, 9 de Setembro, o Campus Uruguaiana sediou a etapa local dos Jogos Escolares do Rio Grande do Sul (JERGS) na modalidade atletismo. Participaram dos jogos escolas municipais e estaduais nas modalidades: atletismo, salto a distância, lançamento de disco, lançamento de tardo, arremesso de peso e salto em altura,</p><p>nas categorias infantil e juvenil. A pista de atletismo foi inaugurada recentemente e foi a primeira vez que o Campus sediou uma modalidade. Além disso, os atletas do IFFAR foram destaques nas seguintes competições: 1º Lugar salto em distância- Carlos Eduardo Oliveira 1º Lugar- 3000m - Julia Helena Bassualdo 1º Lugar salto em altura- Fabrício Prestes 2º Lugar - 400m - Fabrício Prestes 2º Lugar- Revezamento 4x100- masculino: Fabrício Prestes, Thiago Dalla Favera, Carlos Eduardo Oliveira João Vitor Wulff 3º Lugar- 200m - Isadora Balestra 3º Lugar- 400m -Julia Helena Bassualdo 3º Lugar - 100m - José Vitor Wulff Parabéns o todos os atletas por tamanha dedicação.</p>', 'Administrador', 'Competições', 'img/noticias/6b04b6c99b9ba.jpg', '2026-11-13 19:46:03');

-- --------------------------------------------------------

--
-- Estrutura para tabela `noticias_galeria`
--

CREATE TABLE `noticias_galeria` (
  `id_foto` int(11) NOT NULL,
  `id_noticia` int(11) NOT NULL,
  `caminho` varchar(255) NOT NULL,
  `legenda` varchar(150) DEFAULT NULL,
  `ordem` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `noticias_galeria`
--

INSERT INTO `noticias_galeria` (`id_foto`, `id_noticia`, `caminho`, `legenda`, `ordem`) VALUES
(2, 19, 'img/noticias/galeria/gal_6b04b7f714aec.jpg', NULL, 0);

-- --------------------------------------------------------

--
-- Estrutura para tabela `recuperar_senha`
--

CREATE TABLE `recuperar_senha` (
  `id` int(11) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `token` varchar(100) DEFAULT NULL,
  `usado` tinyint(1) NOT NULL DEFAULT 0,
  `data` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `recuperar_senha`
--

INSERT INTO `recuperar_senha` (`id`, `email`, `token`, `usado`, `data`) VALUES
(1, 'admin@iffar.com', '0ce9c45c44f892c2e66fa4c672afa374c430fc319e631afccc3ff922e9ad2524', 0, '2026-10-09 16:05:15'),
(2, 'admin@iffar.com', '1eaa75bcaec85114bdd7dced7b048fdafc9d2a72c301b564f2737010df756a97', 0, '2026-10-09 16:05:15'),
(3, 'guilherme.06120@aluno.iffar.edu.br', 'eab6f797278f318f23762592fef2d24826a9c5f2eb82bedc2b8029a393c9773d', 1, '2026-10-09 16:05:15'),
(4, 'guilherme.06120@aluno.iffar.edu.br', '59235c6fc54cb398d0434578a14d68b9e88894eaa282e1da1460abe703e3894c', 1, '2026-10-09 16:05:15'),
(5, 'guilherme.06120@aluno.iffar.edu.br', 'a05b4bfe6fd9a80b312c855c671761bb2be7cdc3fe8273a614cfb2cadbeeea97', 1, '2026-10-09 16:05:15'),
(6, 'guilherme.06120@aluno.iffar.edu.br', '68155cbb28a4ceb39eeb548f6f9944eed378656e33874950b8447ee6471b0fe4', 1, '2026-10-09 16:05:15'),
(7, 'guilherme.06120@aluno.iffar.edu.br', '88223af9e4fcb1c8ff0eb1c5b31bf0a4dc84c4165ad292360f7838b762fbcb35', 1, '2026-10-09 16:05:15'),
(8, 'guilherme.06120@aluno.iffar.edu.br', 'ac773d076cd1dc10fcc09b9c9922fec656db31d0a1059d866e8298097f9dba07', 1, '2026-10-09 16:05:21'),
(9, 'guilherme.06120@aluno.iffar.edu.br', '8da3f6d78eaac684257328377fcf9b76759af8b49486624a2e890aa737e6a062', 1, '2026-10-09 16:05:24'),
(10, 'guilherme.06120@aluno.iffar.edu.br', '16a90d515e348d07d3323dfd237a83611704ccd4d6170aa2980c6ea150ffa328', 1, '2026-10-09 16:20:09'),
(11, 'guilherme.06120@aluno.iffar.edu.br', '03ba48fcb667f55347d8e943f7e56956e3c7319ebe05e37490c6bad29ec0dcc8', 1, '2026-10-09 16:20:50'),
(12, 'guilherme.06120@aluno.iffar.edu.br', 'a5faba4368bfde8e615d66991bd0840628b6ae11af39c187aa6317c30bf8744f', 1, '2026-10-09 16:22:15'),
(13, 'guilherme.06120@aluno.iffar.edu.br', '4d8c1af445c5ed4d36429fbe0237534c6a6b6a0a341cc1439894a76234a4d63c', 1, '2026-10-09 16:24:25'),
(14, 'guilherme.06120@aluno.iffar.edu.br', '4d8c1af445c5ed4d36429fbe0237534c6a6b6a0a341cc1439894a76234a4d63c', 1, '2026-10-09 16:24:25'),
(15, 'guilherme.06120@aluno.iffar.edu.br', 'e4364de10d1514f415a141d7365a29c0daf6aa3aaae01cdc9dd447abf88e089d', 0, '2026-10-09 16:25:19'),
(16, 'guilherme.06120@aluno.iffar.edu.br', 'e4364de10d1514f415a141d7365a29c0daf6aa3aaae01cdc9dd447abf88e089d', 0, '2026-10-09 16:25:19'),
(17, 'guilherme.06120@aluno.iffar.edu.br', '81720590710cc6365409126b56d0e32dd7e9b9cd9f2357f9f6c2708a40c1224b', 0, '2026-12-02 19:58:46'),
(18, 'guilherme.06120@aluno.iffar.edu.br', 'a1b7d89f813e63df61e155229c23f6f1ded3db495e1bd94111420ed7b5da8e51', 0, '2026-12-02 20:00:00');

-- --------------------------------------------------------

--
-- Estrutura para tabela `treinos`
--

CREATE TABLE `treinos` (
  `id_treino` int(11) NOT NULL,
  `id_esporte` int(11) NOT NULL,
  `dia_semana` varchar(30) DEFAULT NULL,
  `horario_inicio` time DEFAULT NULL,
  `horario_termino` time DEFAULT NULL,
  `local` varchar(100) DEFAULT NULL,
  `categoria` varchar(30) DEFAULT NULL,
  `responsavel` varchar(100) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL,
  `nome` varchar(100) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `senha` varchar(255) DEFAULT NULL,
  `nivel` varchar(20) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `nome`, `email`, `senha`, `nivel`) VALUES
(1, 'Administrador', 'admin@iffar.com', '$2y$10$RpvcaR5t9Cuy6DP7bhk01.pct4E0bbHD86aLXVNiTKH28lFyhCsVe', 'administrador'),
(3, 'Teste', 'teste@iffar.com', '$2y$10$lOemKxuRNzRPdmIxa8rsOusra8hwNvnlDJhx8b/U.1vsoo1WOnqXi', 'administrador'),
(4, 'Guilherme ', 'guilherme.06120@aluno.iffar.edu.br', '$2y$10$AkTGkdzh32i62/ERAcibo.SUvUxPn5oa8YKcOQKLX4kk07I.0pyd6', 'administrador');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `atletas_equipe`
--
ALTER TABLE `atletas_equipe`
  ADD PRIMARY KEY (`id_atleta`),
  ADD KEY `fk_atletas_equipe` (`id_equipe`);

--
-- Índices de tabela `equipes`
--
ALTER TABLE `equipes`
  ADD PRIMARY KEY (`id_equipe`),
  ADD KEY `fk_equipes_esporte` (`id_esporte`);

--
-- Índices de tabela `equipes_galeria`
--
ALTER TABLE `equipes_galeria`
  ADD PRIMARY KEY (`id_foto`),
  ADD KEY `fk_galeria_equipe` (`id_equipe`);

--
-- Índices de tabela `esportes`
--
ALTER TABLE `esportes`
  ADD PRIMARY KEY (`id_esporte`);

--
-- Índices de tabela `esportes_galeria`
--
ALTER TABLE `esportes_galeria`
  ADD PRIMARY KEY (`id_foto`),
  ADD KEY `fk_galeria_esporte` (`id_esporte`);

--
-- Índices de tabela `noticias`
--
ALTER TABLE `noticias`
  ADD PRIMARY KEY (`id_noticia`);

--
-- Índices de tabela `noticias_galeria`
--
ALTER TABLE `noticias_galeria`
  ADD PRIMARY KEY (`id_foto`),
  ADD KEY `fk_galeria_noticia` (`id_noticia`);

--
-- Índices de tabela `recuperar_senha`
--
ALTER TABLE `recuperar_senha`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `treinos`
--
ALTER TABLE `treinos`
  ADD PRIMARY KEY (`id_treino`),
  ADD KEY `id_esporte` (`id_esporte`);

--
-- Índices de tabela `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `atletas_equipe`
--
ALTER TABLE `atletas_equipe`
  MODIFY `id_atleta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `equipes`
--
ALTER TABLE `equipes`
  MODIFY `id_equipe` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `equipes_galeria`
--
ALTER TABLE `equipes_galeria`
  MODIFY `id_foto` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `esportes`
--
ALTER TABLE `esportes`
  MODIFY `id_esporte` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de tabela `esportes_galeria`
--
ALTER TABLE `esportes_galeria`
  MODIFY `id_foto` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `noticias`
--
ALTER TABLE `noticias`
  MODIFY `id_noticia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT de tabela `noticias_galeria`
--
ALTER TABLE `noticias_galeria`
  MODIFY `id_foto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `recuperar_senha`
--
ALTER TABLE `recuperar_senha`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT de tabela `treinos`
--
ALTER TABLE `treinos`
  MODIFY `id_treino` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `atletas_equipe`
--
ALTER TABLE `atletas_equipe`
  ADD CONSTRAINT `fk_atletas_equipe` FOREIGN KEY (`id_equipe`) REFERENCES `equipes` (`id_equipe`) ON DELETE CASCADE;

--
-- Restrições para tabelas `equipes`
--
ALTER TABLE `equipes`
  ADD CONSTRAINT `fk_equipes_esporte` FOREIGN KEY (`id_esporte`) REFERENCES `esportes` (`id_esporte`);

--
-- Restrições para tabelas `equipes_galeria`
--
ALTER TABLE `equipes_galeria`
  ADD CONSTRAINT `fk_galeria_equipe` FOREIGN KEY (`id_equipe`) REFERENCES `equipes` (`id_equipe`) ON DELETE CASCADE;

--
-- Restrições para tabelas `esportes_galeria`
--
ALTER TABLE `esportes_galeria`
  ADD CONSTRAINT `fk_galeria_esporte` FOREIGN KEY (`id_esporte`) REFERENCES `esportes` (`id_esporte`) ON DELETE CASCADE;

--
-- Restrições para tabelas `noticias_galeria`
--
ALTER TABLE `noticias_galeria`
  ADD CONSTRAINT `fk_galeria_noticia` FOREIGN KEY (`id_noticia`) REFERENCES `noticias` (`id_noticia`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
