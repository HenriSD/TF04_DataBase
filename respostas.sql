--Lista de Contatos:

SELECT nome_paciente, telefone_paciente
FROM Paciente
ORDER BY nome_paciente ASC;

--Faturamento Total:
SELECT SUM(valor_consulta) AS faturamento_total
FROM Consulta;

--Agenda do Dia:
SELECT p.nome_paciente, m.nome_medico, c.hora_consulta
FROM Consulta c
JOIN Paciente p ON c.fk_cpf_paciente = p.cpf_paciente
JOIN Medico m ON c.fk_crm_medico = m.crm_medico
ORDER BY c.data_consulta, c.hora_consulta;

--Pacientes Ausentes:
SELECT p.nome_paciente
FROM Paciente p
LEFT JOIN Consulta c ON p.cpf_paciente = c.fk_cpf_paciente
WHERE c.id_consulta IS NULL;

--Especialidades Populares:
SELECT m.especialidade_medico, COUNT(*) AS total_consultas
FROM Consulta c
JOIN Medico m ON c.fk_crm_medico = m.crm_medico
GROUP BY m.especialidade_medico
ORDER BY total_consultas DESC
LIMIT 1;