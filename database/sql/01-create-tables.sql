CREATE TABLE IF NOT EXISTS categoria (
    categoria_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS habilidade (

        habilidade_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
        nome VARCHAR(100) NOT NULL,
        categoria_id INTEGER NOT NULL,

        CONSTRAINT fk_habilidade_categoria
            FOREIGN KEY (categoria_id)
            REFERENCES categoria(categoria_id) 
            ON DELETE NO ACTION
            ON UPDATE NO ACTION
);

CREATE TABLE IF NOT EXISTS instituicao (
    instituicao_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS formacao(
    formacao_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    curso VARCHAR(100) NOT NULL,
    data_inicial DATE NOT NULL,
    data_final DATE,
    status VARCHAR(30) NOT NULL,
    instituicao_id INTEGER NOT NULL,
    
    CONSTRAINT fk_formacao_instituicao
        FOREIGN KEY (instituicao_id)
        REFERENCES instituicao(instituicao_id)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION
);

CREATE TABLE IF NOT EXISTS habilidade_formacao(
    habilidade_formacao_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    habilidade_id INTEGER NOT NULL,
    formacao_id INTEGER NOT NULL,

    CONSTRAINT fk_associativa_habilidade
        FOREIGN KEY (habilidade_id)
        REFERENCES habilidade(habilidade_id)
        ON DELETE CASCADE
        ON UPDATE NO ACTION,

    CONSTRAINT fk_associativa_formacao
        FOREIGN KEY (formacao_id)
        REFERENCES formacao(formacao_id)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION,

    CONSTRAINT uq_habilidade_formacao
        UNIQUE (habilidade_id, formacao_id)
);