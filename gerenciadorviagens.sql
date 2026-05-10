-- Criando o banco de dados!
CREATE DATABASE gerenciadorviagens;

-- destacando que as alterações serão feitas nesse banco !
USE gerenciadorviagens ;

-- Criação da tabela USUARIO
CREATE TABLE USUARIO (
    usuario_id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    senha VARCHAR(255) NOT NULL,
    data_cadastro DATETIME DEFAULT CURRENT_TIMESTAMP,
    preferencias_viagem TEXT
);
 
-- Criação da tabela VIAGEM
CREATE TABLE VIAGEM (
    viagem_id INT PRIMARY KEY AUTO_INCREMENT,
    nome_viagem VARCHAR(255) NOT NULL,
    data_inicio DATE,
    data_fim DATE,
    descricao TEXT,
    orcamento_total DECIMAL(10, 2),
    status VARCHAR(50),
    usuario_id INT, -- Adicionando chave estrangeira para o usuário que criou a viagem (assumindo que haja uma tabela de usuários)
    FOREIGN KEY (usuario_id) REFERENCES USUARIO(usuario_id)
    );
    
    -- Criação da tabela DESTINO
CREATE TABLE DESTINO (
    destino_id INT PRIMARY KEY AUTO_INCREMENT,
    nome_destino VARCHAR(255) NOT NULL,
    pais VARCHAR(100),
    cidade VARCHAR(100),
    descricao TEXT,
    latitude FLOAT,
    longitude FLOAT
);

-- Criação da tabela ATIVIDADE !
CREATE TABLE ATIVIDADE (
    atividade_id INT PRIMARY KEY AUTO_INCREMENT,
    nome_atividade VARCHAR(255) NOT NULL,
    descricao TEXT,
    horario_inicio DATETIME,
    horario_fim DATETIME,
    custo_estimado DECIMAL(10, 2),
    localizacao VARCHAR(255),
    destino_id INT,
    FOREIGN KEY (destino_id) REFERENCES DESTINO(destino_id)
);


 
 