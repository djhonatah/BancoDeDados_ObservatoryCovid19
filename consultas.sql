/*
A. Liste os pacientes pelo nome e seus respectivos sintomas que estão sendo tratados pelo médico Roberto Almeida Santos

B. Liste todos os exames (id, nome) solicitados pelo médico Felipe Costa Barros durante o período de 01.04.2025 e 31.05.2025

C. Crie uma função para listar os hospitais e quantidade total de pacientes internados para cada um entre o período de Abril/2025 e Junho/2025

D. Liste os hospitais e a quantidade média de enfermeiras e médicos alocadas para cada um.

E. Liste os tratamentos e o número médio de exames realizados para pacientes sob registro de tratamento (Analgésico/Corticóide).*/

-- A
SELECT p.nome AS Nome_Paciente, s.descricao AS Sintoma
FROM Profissional prof
INNER JOIN profissional_atende_paciente pap ON prof.Id_profissional = pap.Id_profissional
INNER JOIN Paciente p ON pap.id_paciente = p.id_paciente
INNER JOIN Internacao i ON p.id_paciente = i.id_paciente
INNER JOIN Sintoma s ON i.id_Internacao = s.id_Internacao
WHERE prof.nome = 'Roberto Almeida Santos';

-- B
SELECT e.id_exame AS Id_exame, e.nome AS Nome_exame
FROM Exame e
INNER JOIN Profissional prof ON e.id_medico = prof.Id_profissional
WHERE prof.nome = 'Felipe Costa Barros'
  AND e.data_solicitacao BETWEEN '2025-04-01' AND '2025-05-31';

-- C
DROP PROCEDURE IF EXISTS GetHospitalContagemPacientes;
DELIMITER //
CREATE PROCEDURE GetHospitalContagemPacientes(IN start_date DATE, IN end_date DATE)
BEGIN
    SELECT h.id_hospital AS Id_Hospital,
           h.nome AS Nome_Hospital,
           COUNT(i.id_paciente) AS contagem_pacientes
    FROM Hospital h
    LEFT JOIN Internacao i ON h.id_hospital = i.id_hospital
        AND i.data_hora_entrada BETWEEN start_date AND end_date
    GROUP BY h.id_hospital, h.nome;
END //
DELIMITER ;

CALL GetHospitalContagemPacientes('2025-04-01', '2025-06-30');

-- D
SELECT h.nome AS Hospital,
       ROUND(AVG(m_count.Medicos), 2) AS Qtd_Media_Medicos,
       ROUND(AVG(e_count.Enfermeiros), 2) AS Qtd_Media_Enfermeiros
FROM Hospital h
LEFT JOIN (
    SELECT p.id_hospital, COUNT(DISTINCT m.Id_profissional) AS Medicos
    FROM Profissional p
    LEFT JOIN Medico m ON p.Id_profissional = m.Id_profissional
    GROUP BY p.id_hospital
) m_count ON h.id_hospital = m_count.id_hospital
LEFT JOIN (
    SELECT p.id_hospital, COUNT(DISTINCT e.Id_profissional) AS Enfermeiros
    FROM Profissional p
    LEFT JOIN Enfermeiro e ON p.Id_profissional = e.Id_profissional
    GROUP BY p.id_hospital
) e_count ON h.id_hospital = e_count.id_hospital
GROUP BY h.id_hospital, h.nome;

-- E
SELECT t.nome AS Tratamento, ROUND(AVG(ep.qtd_exames), 2) AS Media_exames
FROM Tratamento t
JOIN Registro_Tratamento rt ON t.id_Tratamento = rt.id_Tratamento
LEFT JOIN (
    SELECT id_paciente, COUNT(*) AS qtd_exames
    FROM Exame
    GROUP BY id_paciente
) ep ON rt.id_paciente = ep.id_paciente
WHERE rt.tipo IN ('Analgésico', 'Corticóide')
GROUP BY t.id_Tratamento, t.nome;
