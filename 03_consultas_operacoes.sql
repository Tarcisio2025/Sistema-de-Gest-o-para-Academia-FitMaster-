SELECT
    nome_aluno,
    email,
    data_matricula
FROM
    Aluno
WHERE
    YEAR(data_matricula) = 2024 -- Filtrar pelo ano de matrícula
ORDER BY
    nome_aluno ASC; -- Ordenar alfabeticamente

SELECT
    id_pagamento,
    data_pagamento,
    valor_pago,
    status_pagamento
FROM
    Pagamento
ORDER BY
    data_pagamento DESC -- Ordenar da data mais recente para a mais antiga
LIMIT 2; -- Limitar a apenas 2 resultados

SELECT
    A.nome_aluno,
    P.valor_pago,
    P.mes_referencia
FROM
    Aluno A
JOIN
    Pagamento P ON A.id_aluno = P.id_aluno
WHERE
    P.status_pagamento = 'Pendente' -- Filtrar por status
ORDER BY
    A.nome_aluno; 
    
SELECT
    F.nome_completo AS Nome_Funcionario,
    F.cargo,
    COUNT(P.id_presenca) AS Total_Presencas_Registradas
FROM
    Funcionario F
LEFT JOIN
    Presenca P ON F.id_funcionario = P.id_funcionario
WHERE
    F.cargo = 'Professor'
GROUP BY
    F.nome_completo, F.cargo;

SELECT
    nome_completo,
    cargo,
    telefone
FROM
    Funcionario
WHERE
    cargo NOT IN ('Coordenador')
ORDER BY
    cargo, nome_completo;
    
UPDATE Funcionario
SET cargo = 'Professor Sênior', telefone = '(83) 99123-9999'
WHERE nome_completo = 'Juliana Paes';

UPDATE Pagamento
SET status_pagamento = 'Pago'
WHERE status_pagamento = 'Pendente' AND id_aluno = 4; -- Aluno Daniela Vaz

UPDATE Aluno
SET data_matricula = '2023-10-10'
WHERE nome_aluno = 'Elias Ferreira' AND data_matricula = '2023-10-05';

DELETE FROM Pagamento
WHERE id_aluno = 1 AND mes_referencia = 5 AND status_pagamento = 'Pendente';

DELETE FROM Presenca
WHERE data_presenca = '2024-05-03' AND hora_entrada = '07:50:00';

DELETE FROM Funcionario
WHERE cargo = 'Secretário' AND nome_completo = 'Lucas Rocha';

