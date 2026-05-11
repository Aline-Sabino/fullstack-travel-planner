-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 11/05/2026 às 23:43
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `gerenciadorviagens`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `atividade`
--

CREATE TABLE `atividade` (
  `atividade_id` int(11) NOT NULL,
  `nome_atividade` varchar(255) NOT NULL,
  `descricao` text DEFAULT NULL,
  `horario_limite` datetime DEFAULT NULL,
  `horario_fim` datetime DEFAULT NULL,
  `custo_estimado` decimal(10,2) DEFAULT NULL,
  `localizacao` varchar(255) DEFAULT NULL,
  `destino_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `destino`
--

CREATE TABLE `destino` (
  `destino_id` int(11) NOT NULL,
  `nome_destino` varchar(255) NOT NULL,
  `pais` varchar(100) DEFAULT NULL,
  `cidade` varchar(100) DEFAULT NULL,
  `descricao` text DEFAULT NULL,
  `latitude` float DEFAULT NULL,
  `longitude` float DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `hospedagens`
--

CREATE TABLE `hospedagens` (
  `id_hospedagem` int(11) NOT NULL,
  `viagem_id` int(11) DEFAULT NULL,
  `nome_hotel` varchar(100) NOT NULL,
  `endereco` varchar(150) DEFAULT NULL,
  `check_in` date DEFAULT NULL,
  `check_out` date DEFAULT NULL,
  `valor_total` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `participantes`
--

CREATE TABLE `participantes` (
  `id_participante` int(11) NOT NULL,
  `viagem_id` int(11) DEFAULT NULL,
  `nome` varchar(100) NOT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `contato_emergencia` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `roteiros`
--

CREATE TABLE `roteiros` (
  `id_roteiro` int(11) NOT NULL,
  `viagem_id` int(11) DEFAULT NULL,
  `data_roteiro` date DEFAULT NULL,
  `observacoes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `roteiro_atividade`
--

CREATE TABLE `roteiro_atividade` (
  `id_roteiro_atividade` int(11) NOT NULL,
  `id_roteiro` int(11) DEFAULT NULL,
  `atividade_id` int(11) DEFAULT NULL,
  `horario` time DEFAULT NULL,
  `ordem_atividade` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `transportes`
--

CREATE TABLE `transportes` (
  `id_transporte` int(11) NOT NULL,
  `viagem_id` int(11) DEFAULT NULL,
  `tipo_transporte` varchar(50) DEFAULT NULL,
  `empresa` varchar(100) DEFAULT NULL,
  `origem` varchar(100) DEFAULT NULL,
  `destino` varchar(100) DEFAULT NULL,
  `data_saida` datetime DEFAULT NULL,
  `data_chegada` datetime DEFAULT NULL,
  `valor` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuario`
--

CREATE TABLE `usuario` (
  `usuario_id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `data_cadastro` datetime DEFAULT current_timestamp(),
  `preferencias_viagem` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `viagem`
--

CREATE TABLE `viagem` (
  `viagem_id` int(11) NOT NULL,
  `nome_viagem` varchar(255) NOT NULL,
  `data_inicio` date DEFAULT NULL,
  `data_fim` date DEFAULT NULL,
  `descricao` text DEFAULT NULL,
  `orcamento_total` decimal(10,2) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `usuario_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `atividade`
--
ALTER TABLE `atividade`
  ADD PRIMARY KEY (`atividade_id`),
  ADD KEY `destino_id` (`destino_id`);

--
-- Índices de tabela `destino`
--
ALTER TABLE `destino`
  ADD PRIMARY KEY (`destino_id`);

--
-- Índices de tabela `hospedagens`
--
ALTER TABLE `hospedagens`
  ADD PRIMARY KEY (`id_hospedagem`),
  ADD KEY `viagem_id` (`viagem_id`);

--
-- Índices de tabela `participantes`
--
ALTER TABLE `participantes`
  ADD PRIMARY KEY (`id_participante`),
  ADD KEY `viagem_id` (`viagem_id`);

--
-- Índices de tabela `roteiros`
--
ALTER TABLE `roteiros`
  ADD PRIMARY KEY (`id_roteiro`),
  ADD KEY `viagem_id` (`viagem_id`);

--
-- Índices de tabela `roteiro_atividade`
--
ALTER TABLE `roteiro_atividade`
  ADD PRIMARY KEY (`id_roteiro_atividade`),
  ADD KEY `id_roteiro` (`id_roteiro`),
  ADD KEY `atividade_id` (`atividade_id`);

--
-- Índices de tabela `transportes`
--
ALTER TABLE `transportes`
  ADD PRIMARY KEY (`id_transporte`),
  ADD KEY `viagem_id` (`viagem_id`);

--
-- Índices de tabela `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`usuario_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Índices de tabela `viagem`
--
ALTER TABLE `viagem`
  ADD PRIMARY KEY (`viagem_id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `atividade`
--
ALTER TABLE `atividade`
  MODIFY `atividade_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `destino`
--
ALTER TABLE `destino`
  MODIFY `destino_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `hospedagens`
--
ALTER TABLE `hospedagens`
  MODIFY `id_hospedagem` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `participantes`
--
ALTER TABLE `participantes`
  MODIFY `id_participante` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `roteiros`
--
ALTER TABLE `roteiros`
  MODIFY `id_roteiro` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `roteiro_atividade`
--
ALTER TABLE `roteiro_atividade`
  MODIFY `id_roteiro_atividade` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `transportes`
--
ALTER TABLE `transportes`
  MODIFY `id_transporte` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `usuario`
--
ALTER TABLE `usuario`
  MODIFY `usuario_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `viagem`
--
ALTER TABLE `viagem`
  MODIFY `viagem_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `atividade`
--
ALTER TABLE `atividade`
  ADD CONSTRAINT `atividade_ibfk_1` FOREIGN KEY (`destino_id`) REFERENCES `destino` (`destino_id`);

--
-- Restrições para tabelas `hospedagens`
--
ALTER TABLE `hospedagens`
  ADD CONSTRAINT `hospedagens_ibfk_1` FOREIGN KEY (`viagem_id`) REFERENCES `viagem` (`viagem_id`);

--
-- Restrições para tabelas `participantes`
--
ALTER TABLE `participantes`
  ADD CONSTRAINT `participantes_ibfk_1` FOREIGN KEY (`viagem_id`) REFERENCES `viagem` (`viagem_id`);

--
-- Restrições para tabelas `roteiros`
--
ALTER TABLE `roteiros`
  ADD CONSTRAINT `roteiros_ibfk_1` FOREIGN KEY (`viagem_id`) REFERENCES `viagem` (`viagem_id`);

--
-- Restrições para tabelas `roteiro_atividade`
--
ALTER TABLE `roteiro_atividade`
  ADD CONSTRAINT `roteiro_atividade_ibfk_1` FOREIGN KEY (`id_roteiro`) REFERENCES `roteiros` (`id_roteiro`),
  ADD CONSTRAINT `roteiro_atividade_ibfk_2` FOREIGN KEY (`atividade_id`) REFERENCES `atividade` (`atividade_id`);

--
-- Restrições para tabelas `transportes`
--
ALTER TABLE `transportes`
  ADD CONSTRAINT `transportes_ibfk_1` FOREIGN KEY (`viagem_id`) REFERENCES `viagem` (`viagem_id`);

--
-- Restrições para tabelas `viagem`
--
ALTER TABLE `viagem`
  ADD CONSTRAINT `viagem_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`usuario_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
