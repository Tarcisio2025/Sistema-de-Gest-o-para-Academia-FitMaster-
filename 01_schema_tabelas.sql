-- Tabela 1: Aluno (Deve ser criada antes, pois outras tabelas a referenciam)
CREATE TABLE Aluno (
    id_aluno INT AUTO_INCREMENT PRIMARY KEY, -- Chave primária autocontida
    nome_aluno VA-- TabRCHAR(255) NOT NULL,
    cpf VARCHAR(14) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE,
    telefone VARCHAR(20),
    data_matricula DATE
);

-- Tabela 2: Funcionário
CREATE TABLE Funcionario (
    id_funcionario INT AUTO_INCREMENT PRIMARY KEY,
    nome_completo VARCHAR(255) NOT NULL,
    cargo VARCHAR(100),
    cpf VARCHAR(14) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE,
    telefone VARCHAR(20)
);

-- Tabela 3: Presença (Tabela de registros de acesso ou aula)
CREATE TABLE Presenca (
    id_presenca INT AUTO_INCREMENT PRIMARY KEY,
    data_presenca DATE NOT NULL,
    hora_entrada TIME, -- Hora de entrada (se for o caso)
    id_funcionario INT -- Quem registrou a presença (Chave estrangeira opcional)
    -- NOTA: A FOREIGN KEY para id_funcionario pode ser adicionada aqui, se necessário.
);

-- Tabela 4: Pagamento
CREATE TABLE Pagamento (
    id_pagamento INT AUTO_INCREMENT PRIMARY KEY,
    id_aluno INT NOT NULL,
    data_pagamento DATE NOT NULL,
    mes_referencia INT NOT NULL,
    valor_pago DECIMAL(10, 2) NOT NULL,
    status_pagamento VARCHAR(50) NOT NULL,
    
    FOREIGN KEY (id_aluno) REFERENCES Aluno(id_aluno)
);

-- Tabela 5: Realiza_Presenca (Tabela de relacionamento N:M entre Funcionario e Presenca)
CREATE TABLE Realiza_Presenca (
    id_funcionario INT NOT NULL,
    id_presenca INT NOT NULL,
    
    PRIMARY KEY (id_funcionario, id_presenca), -- Chave primária composta
    FOREIGN KEY (id_funcionario) REFERENCES Funcionario(id_funcionario),
    FOREIGN KEY (id_presenca) REFERENCES Presenca(id_presenca)
);
