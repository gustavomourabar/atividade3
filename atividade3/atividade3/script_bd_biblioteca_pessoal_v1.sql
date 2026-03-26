CREATE DATABASE IF NOT EXISTS biblioteca_pessoal
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE biblioteca_pessoal;

CREATE TABLE usuario (
    id_usuario INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    senha VARCHAR(255) NOT NULL,
    data_cadastro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    data_atualizacao TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT pk_usuario PRIMARY KEY (id_usuario),
    CONSTRAINT uq_usuario_email UNIQUE (email)
) ENGINE=InnoDB;

CREATE TABLE autor (
    id_autor INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    ano_nascimento YEAR NULL,
    ano_morte YEAR NULL,
    apresentacao TEXT NULL,
    data_cadastro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    data_atualizacao TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT pk_autor PRIMARY KEY (id_autor),
    CONSTRAINT uq_autor_nome UNIQUE (nome)
) ENGINE=InnoDB;

CREATE TABLE editora (
    id_editora INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    cidade VARCHAR(64) NULL,
    estado VARCHAR(64) NULL,
    pais VARCHAR(64) NULL,
    data_cadastro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    data_atualizacao TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT pk_editora PRIMARY KEY (id_editora),
    CONSTRAINT uq_editora_nome UNIQUE (nome)
) ENGINE=InnoDB;

CREATE TABLE categoria (
    id_categoria INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(128) NOT NULL,
    descricao TEXT NULL,
    data_cadastro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    data_atualizacao TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT pk_categoria PRIMARY KEY (id_categoria),
    CONSTRAINT uq_categoria_nome UNIQUE (nome)
) ENGINE=InnoDB;

CREATE TABLE livro (
    id_livro INT NOT NULL AUTO_INCREMENT,
    id_usuario INT NOT NULL,
    id_autor INT NOT NULL,
    id_editora INT NOT NULL,
    id_categoria INT NOT NULL,
    titulo VARCHAR(255) NOT NULL,
    sinopse TEXT NULL,
    ano_publicacao YEAR NULL,
    lido BOOLEAN NOT NULL DEFAULT FALSE,
    data_cadastro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    data_atualizacao TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT pk_livro PRIMARY KEY (id_livro),
    CONSTRAINT fk_livro_usuario
        FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_livro_autor
        FOREIGN KEY (id_autor) REFERENCES autor(id_autor)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_livro_editora
        FOREIGN KEY (id_editora) REFERENCES editora(id_editora)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_livro_categoria
        FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;
