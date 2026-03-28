-- ============================================================================
-- OBSERVATÓRIO COVID-19 — INSERÇÃO DE DADOS
-- ============================================================================

USE ObservatorioCovid19;

-- ============================================================================
-- Permissao
-- ============================================================================
INSERT INTO Permissao (nome_Permissao, descricao) VALUES
('Acesso Total', 'Acesso completo a todas as funcionalidades do sistema'),
('Acesso Parcial', 'Acesso limitado a consultas e registros clínicos');

-- ============================================================================
-- Hospital
-- ============================================================================
INSERT INTO Hospital (nome, cnpj, endereco, macro_regiao, cidade) VALUES
('Hospital São Francisco de Assis | Unidade Centro', '12345678000199',
 'Av. Brasil, 1500, Centro, CEP 01001000, São Paulo, SP',
 'Sudeste', 'São Paulo'),
('Hospital Santa Catarina | Unidade Sul', '98765432000188',
 'Rua das Flores, 400, Boa Vista, CEP 80010000, Curitiba, PR',
 'Sul', 'Curitiba');

-- ============================================================================
-- Tratamento
-- ============================================================================
INSERT INTO Tratamento (nome, descricao) VALUES
('Analgesia Controlada', 'Tratamento com analgésicos para controle de dor'),
('Corticoterapia', 'Tratamento com corticóides para inflamação respiratória');

-- ============================================================================
-- Medicacao
-- ============================================================================
INSERT INTO Medicacao (nome) VALUES
('Paracetamol'),
('Ibuprofeno'),
('Dexametasona'),
('Azitromicina');

-- ============================================================================
-- Alergia
-- ============================================================================
INSERT INTO Alergia (descricao) VALUES
('Alergia à azitromicina'),
('Asma exacerbada'),
('Alergia a dipirona');

-- ============================================================================
-- Profissional
-- ============================================================================
INSERT INTO Profissional (id_hospital, nome, cpf, cnpj, endereco, telefone_celular, telefone_fixo, telefone_contato) VALUES
(1, 'Roberto Almeida Santos', '12345678901', '11223344000155',
 'Rua Augusta, 114, Consolação, São Paulo, SP',
 '11987654321', NULL, '1133334444'),
(1, 'Luiza Miranda Costa', '23456789012', '22334455000166',
 'Av. Paulista, 1000, Bela Vista, São Paulo, SP',
 NULL, '1132225555', '11977778888'),
(2, 'Felipe Costa Barros', '34567890123', '33445566000177',
 'Av. Batel, 150, Batel, Curitiba, PR',
 '41988889999', '4133445566', NULL),
(2, 'Gabriela Nunes', '45678901234', '44556677000188',
 'Rua XV de Novembro, 250, Centro, Curitiba, PR',
 '41977776666', '4132221111', NULL);

-- ============================================================================
-- Medico
-- ============================================================================
INSERT INTO Medico (Id_profissional, CRM, especialidade, dias_de_plantao) VALUES
(1, 'CRM-SP 12345', 'Clínico Geral', 'SEG-QUI-SEX'),
(3, 'CRM-PR 54321', 'Infectologista', 'SEG-QUI-SAB');

-- ============================================================================
-- Enfermeiro
-- ============================================================================
INSERT INTO Enfermeiro (Id_profissional, COREM, dias_de_plantao) VALUES
(2, 'COREN-SP 98765', 'TER-QUA'),
(4, 'COREN-PR 12345', 'TER-QUA');

-- ============================================================================
-- Paciente
-- ============================================================================
INSERT INTO Paciente (cidade, contato_acompanhante, nome, estado, cpf, endereco, RG, afiliacoes) VALUES
('São Paulo', 'Marcos Mendes - 11999998888',
 'Carlos Eduardo Mendes', 'SP', '56789012345',
 'Rua Vergueiro, 500, Liberdade, São Paulo, SP',
 '123456789', 'Mãe: Ana Silva Mendes | Pai: João Mendes'),
('São Paulo', 'Silvia Silva - 11988887777',
 'Ricardo Gomes Silva', 'SP', '67890123456',
 'Av. Ipiranga, 200, República, São Paulo, SP',
 '987654321', 'Mãe: Maria Gomes | Pai: Pedro Silva'),
('Curitiba', 'Julio Lima - 41999996666',
 'Fernanda Lima Oliveira', 'PR', '78901234567',
 'Rua Mateus Leme, 100, Centro Cívico, Curitiba, PR',
 '345678901', 'Mãe: Claudia Lima | Pai: Roberto Oliveira'),
('Curitiba', 'Larissa Rocha - 41988885555',
 'Camila Rocha Teixeira', 'PR', '89012345678',
 'Av. República Argentina, 300, Água Verde, Curitiba, PR',
 '456789012', 'Mãe: Patricia Rocha | Pai: Fernando Teixeira');

-- ============================================================================
-- Usuario
-- ============================================================================
INSERT INTO Usuario (id_hospital, id_Permissao, senha, login_user, perfil) VALUES
(1, 1, 'senha123', 'roberto_dr', 'Medico'),
(1, 2, 'senha456', 'luiza_enf', 'Enfermeiro'),
(2, 1, 'senha789', 'felipe_dr', 'Medico'),
(2, 2, 'senha321', 'gabriela_enf', 'Enfermeiro');

-- ============================================================================
-- profissional_atende_paciente
-- ============================================================================
INSERT INTO profissional_atende_paciente (Id_profissional, id_paciente, data_inicio, data_fim) VALUES
(1, 1, '2025-05-24 16:00:00', NULL),
(1, 2, '2025-04-21 13:00:00', '2025-05-01 10:00:00'),
(3, 3, '2025-05-15 10:00:00', NULL),
(3, 4, '2025-04-10 15:00:00', '2025-04-25 10:00:00');

-- ============================================================================
-- paciente_toma_medicacao
-- ============================================================================
INSERT INTO paciente_toma_medicacao (id_Medicacao, id_paciente, dose, data_inicio, data_fim, frequencia, via_administracao, observacoes) VALUES
(1, 1, '500mg', '2025-05-24 16:00:00', '2025-06-08 16:00:00',
 'A cada 6h', 'Oral', 'Controle de dor — sonolência como efeito colateral'),
(2, 3, '400mg', '2025-05-15 10:00:00', '2025-05-25 10:00:00',
 'A cada 8h', 'Oral', 'Anti-inflamatório — náusea como efeito colateral');

-- ============================================================================
-- paciente_possui_alergia
-- ============================================================================
INSERT INTO paciente_possui_alergia (id_alergia, id_paciente) VALUES
(1, 1),
(2, 3);

-- ============================================================================
-- Internacao
-- ============================================================================
INSERT INTO Internacao (id_hospital, id_paciente, data_hora_entrada, observacoes) VALUES
(1, 1, '2025-05-24 15:30:00', 'Paciente apresenta sinais de enxaqueca crônica'),
(1, 2, '2025-04-21 12:30:07', 'Paciente com tosse seca persistente'),
(2, 3, '2025-05-15 09:00:00', 'Paciente com dispneia e dificuldade respiratória'),
(2, 4, '2025-04-10 14:45:00', 'Paciente com febre alta há 4 dias');

-- ============================================================================
-- Sintoma
-- ============================================================================
INSERT INTO Sintoma (id_Internacao, descricao) VALUES
(1, 'Crise de Enxaqueca — Duração: 2 dias, Intensidade: Alta'),
(2, 'Tosse seca persistente — Duração: 5 dias, Intensidade: Moderada'),
(3, 'Dispneia — Duração: 3 dias, Intensidade: Alta'),
(4, 'Febre alta — Duração: 4 dias, Intensidade: Alta');

-- ============================================================================
-- Sinais_Clinicos
-- ============================================================================
INSERT INTO Sinais_Clinicos (id_Internacao, oxigenacao, nivel_de_consciencia, bpm, respiracao, confusao, febre, nivel_de_dor) VALUES
(1, '95%', 'Alerta (1)', '95', '18 rpm', FALSE, '38.5 C', 4),
(3, '88%', 'Inconsciente (4)', '55', '28 rpm', TRUE, '39.2 C', 8);

-- ============================================================================
-- Acompanhante
-- ============================================================================
INSERT INTO Acompanhante (id_Internacao, nome, telefone, parentesco) VALUES
(1, 'Marcos Mendes', '11999998888', 'Pai'),
(2, 'Silvia Silva', '11988887777', 'Irmã'),
(3, 'Julio Lima', '41999996666', 'Tio'),
(4, 'Larissa Rocha', '41988885555', 'Prima');

-- ============================================================================
-- Exame
-- ============================================================================
INSERT INTO Exame (id_medico, id_paciente, origem, classificacao, tipo, nome, codigo, data_solicitacao) VALUES
(1, 1, 'Hospital (Público)', 'Laboratorial', 'COVID-19', 'Olfatometria', 'EX-OLF-001', '2025-05-28 08:00:00'),
(1, 2, 'Rede Particular', 'Imagem', 'COVID-19', 'Tomografia Computadorizada', 'EX-TC-002', '2025-04-30 17:00:00'),
(3, 3, 'Hospital (Público)', 'Laboratorial', 'COVID-19', 'Hemograma Completo', 'EX-HEM-003', '2025-05-18 19:00:00'),
(3, 4, 'Hospital (Público)', 'Laboratorial', 'COVID-19', 'Gustometria', 'EX-GUS-004', '2025-04-19 13:45:00');

-- ============================================================================
-- Evolucao_Clinica
-- ============================================================================
INSERT INTO Evolucao_Clinica (Id_medico, id_paciente, data, nivel_de_dor, oxigenacao, observacoes, desfecho, consciencia, febre, medicamentos_administrados) VALUES
(1, 1, '2025-06-04 16:00:00', 3, '95%',
 'Paciente relata leve dor de cabeça e tontura. Liberado com receita.',
 'Alta', 'Lúcido', '37.2 C (Baixa)', 'Paracetamol 750mg'),
(3, 3, '2025-05-22 10:00:00', 8, '85%',
 'Após Hemograma, submeter a novos exames.',
 NULL, 'Inconsciente', '39.2 C (Alta)', 'Ibuprofeno 400mg');

-- ============================================================================
-- Registro_Tratamento
-- ============================================================================
INSERT INTO Registro_Tratamento (Id_medico, id_Tratamento, id_paciente, tipo, data_de_inicio, data_de_fim) VALUES
(1, 1, 1, 'Analgésico', '2025-06-01 08:00:00', '2025-06-15 08:00:00'),
(3, 2, 3, 'Corticóide', '2025-05-20 10:00:00', '2025-05-25 10:00:00');