-- ============================================================================
-- OBSERVATÓRIO COVID-19 — CRIAÇÃO DE TABELAS
-- ============================================================================

CREATE DATABASE IF NOT EXISTS ObservatorioCovid19;
USE ObservatorioCovid19;

-- ============================================================================
-- TABELAS INDEPENDENTES (sem FK)
-- ============================================================================

-- PERMISSÃO
CREATE TABLE Permissao (
    id_Permissao INT AUTO_INCREMENT PRIMARY KEY,
    nome_Permissao VARCHAR(80) NOT NULL,
    descricao VARCHAR(200)
);

-- HOSPITAL
CREATE TABLE Hospital (
    id_hospital INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cnpj CHAR(14) NOT NULL UNIQUE,
    endereco VARCHAR(200),
    macro_regiao VARCHAR(80),
    cidade VARCHAR(80)
);

-- TRATAMENTO
CREATE TABLE Tratamento (
    id_Tratamento INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(80) NOT NULL,
    descricao VARCHAR(200)
);

-- MEDICAÇÃO
CREATE TABLE Medicacao (
    id_Medicacao INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(80) NOT NULL
);

-- ALERGIA
CREATE TABLE Alergia (
    id_alergia INT AUTO_INCREMENT PRIMARY KEY,
    descricao VARCHAR(200) NOT NULL
);

-- ============================================================================
-- PROFISSIONAL DE SAÚDE + ESPECIALIZAÇÕES
-- ============================================================================

-- PROFISSIONAL
CREATE TABLE Profissional (
    Id_profissional INT AUTO_INCREMENT PRIMARY KEY,
    id_hospital INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    cpf CHAR(11) NOT NULL UNIQUE,
    cnpj CHAR(14),
    endereco VARCHAR(200),
    telefone_celular VARCHAR(15),
    telefone_fixo VARCHAR(15),
    telefone_contato VARCHAR(15),
    CONSTRAINT fk_profissional_hospital FOREIGN KEY (id_hospital)
        REFERENCES Hospital(id_hospital)
);

-- MÉDICO (especialização de Profissional)
CREATE TABLE Medico (
    Id_profissional INT PRIMARY KEY,
    CRM VARCHAR(13) NOT NULL UNIQUE,
    especialidade VARCHAR(80) NOT NULL,
    dias_de_plantao VARCHAR(50),
    CONSTRAINT fk_medico_profissional FOREIGN KEY (Id_profissional)
        REFERENCES Profissional(Id_profissional)
);

-- ENFERMEIRO (especialização de Profissional)
CREATE TABLE Enfermeiro (
    Id_profissional INT PRIMARY KEY,
    COREM VARCHAR(15) NOT NULL UNIQUE,
    dias_de_plantao VARCHAR(50),
    CONSTRAINT fk_enfermeiro_profissional FOREIGN KEY (Id_profissional)
        REFERENCES Profissional(Id_profissional)
);

-- ============================================================================
-- PACIENTE
-- ============================================================================

CREATE TABLE Paciente (
    id_paciente INT AUTO_INCREMENT PRIMARY KEY,
    cidade VARCHAR(80),
    contato_acompanhante VARCHAR(150),
    nome VARCHAR(100) NOT NULL,
    estado CHAR(2),
    cpf CHAR(11) NOT NULL UNIQUE,
    endereco VARCHAR(200),
    RG VARCHAR(20),
    afiliacoes VARCHAR(200)
);

-- ============================================================================
-- USUÁRIO
-- ============================================================================

CREATE TABLE Usuario (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    id_hospital INT NOT NULL,
    id_Permissao INT NOT NULL,
    senha VARCHAR(60) NOT NULL,
    login_user VARCHAR(30) NOT NULL UNIQUE,
    perfil VARCHAR(50),
    CONSTRAINT fk_usuario_hospital FOREIGN KEY (id_hospital)
        REFERENCES Hospital(id_hospital),
    CONSTRAINT fk_usuario_permissao FOREIGN KEY (id_Permissao)
        REFERENCES Permissao(id_Permissao)
);

-- ============================================================================
-- TABELAS ASSOCIATIVAS E DE RELACIONAMENTO
-- ============================================================================

-- PROFISSIONAL ATENDE PACIENTE
CREATE TABLE profissional_atende_paciente (
    id_atendimento INT AUTO_INCREMENT PRIMARY KEY,
    Id_profissional INT NOT NULL,
    id_paciente INT NOT NULL,
    data_inicio DATETIME NOT NULL,
    data_fim DATETIME,
    CONSTRAINT fk_atende_profissional FOREIGN KEY (Id_profissional)
        REFERENCES Profissional(Id_profissional),
    CONSTRAINT fk_atende_paciente FOREIGN KEY (id_paciente)
        REFERENCES Paciente(id_paciente)
);

-- PACIENTE TOMA MEDICAÇÃO
CREATE TABLE paciente_toma_medicacao (
    id_toma INT AUTO_INCREMENT PRIMARY KEY,
    id_Medicacao INT NOT NULL,
    id_paciente INT NOT NULL,
    dose VARCHAR(50),
    data_inicio DATETIME,
    data_fim DATETIME,
    frequencia VARCHAR(50),
    via_administracao VARCHAR(50),
    observacoes VARCHAR(200),
    CONSTRAINT fk_toma_medicacao FOREIGN KEY (id_Medicacao)
        REFERENCES Medicacao(id_Medicacao),
    CONSTRAINT fk_toma_paciente FOREIGN KEY (id_paciente)
        REFERENCES Paciente(id_paciente)
);

-- PACIENTE POSSUI ALERGIA
CREATE TABLE paciente_possui_alergia (
    id_alergia INT NOT NULL,
    id_paciente INT NOT NULL,
    PRIMARY KEY (id_alergia, id_paciente),
    CONSTRAINT fk_possui_alergia FOREIGN KEY (id_alergia)
        REFERENCES Alergia(id_alergia),
    CONSTRAINT fk_possui_paciente FOREIGN KEY (id_paciente)
        REFERENCES Paciente(id_paciente)
);

-- ============================================================================
-- INTERNAÇÃO E REGISTROS CLÍNICOS
-- ============================================================================

-- INTERNAÇÃO
CREATE TABLE Internacao (
    id_Internacao INT AUTO_INCREMENT PRIMARY KEY,
    id_hospital INT NOT NULL,
    id_paciente INT NOT NULL,
    data_hora_entrada DATETIME NOT NULL,
    observacoes VARCHAR(200),
    CONSTRAINT fk_internacao_hospital FOREIGN KEY (id_hospital)
        REFERENCES Hospital(id_hospital),
    CONSTRAINT fk_internacao_paciente FOREIGN KEY (id_paciente)
        REFERENCES Paciente(id_paciente)
);

-- SINAIS CLÍNICOS
CREATE TABLE Sinais_Clinicos (
    id_sinais INT AUTO_INCREMENT PRIMARY KEY,
    id_Internacao INT NOT NULL,
    oxigenacao VARCHAR(50),
    nivel_de_consciencia VARCHAR(50),
    bpm VARCHAR(50),
    respiracao VARCHAR(50),
    confusao BOOLEAN,
    febre VARCHAR(50),
    nivel_de_dor INT,
    CONSTRAINT fk_sinais_internacao FOREIGN KEY (id_Internacao)
        REFERENCES Internacao(id_Internacao)
);

-- ACOMPANHANTE
CREATE TABLE Acompanhante (
    id_acompanhante INT AUTO_INCREMENT PRIMARY KEY,
    id_Internacao INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(15),
    parentesco VARCHAR(50),
    CONSTRAINT fk_acomp_internacao FOREIGN KEY (id_Internacao)
        REFERENCES Internacao(id_Internacao)
);

-- SINTOMA
CREATE TABLE Sintoma (
    id_sintoma INT AUTO_INCREMENT PRIMARY KEY,
    id_Internacao INT NOT NULL,
    descricao VARCHAR(200) NOT NULL,
    CONSTRAINT fk_sintoma_internacao FOREIGN KEY (id_Internacao)
        REFERENCES Internacao(id_Internacao)
);

-- ============================================================================
-- EVOLUÇÃO CLÍNICA
-- ============================================================================

CREATE TABLE Evolucao_Clinica (
    id_evolucao INT AUTO_INCREMENT PRIMARY KEY,
    Id_medico INT NOT NULL,
    id_paciente INT NOT NULL,
    data DATETIME NOT NULL,
    nivel_de_dor INT,
    oxigenacao VARCHAR(50),
    observacoes VARCHAR(200),
    desfecho VARCHAR(50),
    consciencia VARCHAR(50),
    febre VARCHAR(50),
    medicamentos_administrados VARCHAR(200),
    CONSTRAINT fk_evolucao_medico FOREIGN KEY (Id_medico)
        REFERENCES Medico(Id_profissional),
    CONSTRAINT fk_evolucao_paciente FOREIGN KEY (id_paciente)
        REFERENCES Paciente(id_paciente)
);

-- ============================================================================
-- REGISTRO DE TRATAMENTO
-- ============================================================================

CREATE TABLE Registro_Tratamento (
    ID_Registro INT AUTO_INCREMENT PRIMARY KEY,
    Id_medico INT NOT NULL,
    id_Tratamento INT NOT NULL,
    id_paciente INT NOT NULL,
    tipo VARCHAR(50),
    data_de_inicio DATETIME,
    data_de_fim DATETIME,
    CONSTRAINT fk_reg_trat_medico FOREIGN KEY (Id_medico)
        REFERENCES Medico(Id_profissional),
    CONSTRAINT fk_reg_trat_tratamento FOREIGN KEY (id_Tratamento)
        REFERENCES Tratamento(id_Tratamento),
    CONSTRAINT fk_reg_trat_paciente FOREIGN KEY (id_paciente)
        REFERENCES Paciente(id_paciente)
);

-- ============================================================================
-- EXAME
-- ============================================================================

CREATE TABLE Exame (
    id_exame INT AUTO_INCREMENT PRIMARY KEY,
    id_medico INT NOT NULL,
    id_paciente INT NOT NULL,
    origem VARCHAR(80),
    classificacao VARCHAR(60),
    tipo VARCHAR(60),
    nome VARCHAR(80) NOT NULL,
    codigo VARCHAR(20),
    data_solicitacao DATETIME NOT NULL,
    CONSTRAINT fk_exame_medico FOREIGN KEY (id_medico)
        REFERENCES Medico(Id_profissional),
    CONSTRAINT fk_exame_paciente FOREIGN KEY (id_paciente)
        REFERENCES Paciente(id_paciente)
);
