-- Criação da tabela cachorros
CREATE TABLE IF NOT EXISTS cachorros (
  id SERIAL PRIMARY KEY,
  nome VARCHAR(60) NOT NULL,
  tutor VARCHAR(60) NOT NULL,
  nascimento DATE NOT NULL,
  sexo INTEGER NOT NULL,
  status INTEGER NOT NULL DEFAULT 1
);

COMMENT ON COLUMN cachorros.sexo IS '0 - Masculino / 1 - Feminino';
COMMENT ON COLUMN cachorros.status IS '0 - Inativo / 1 - Ativo';

-- Inserções de exemplo (10 registros aleatórios)
INSERT INTO cachorros (nome, tutor, nascimento, sexo, status) VALUES
('Tobby', 'Ana Silva', '2018-04-12', 0, 1),
('Luna', 'Carlos Souza', '2020-09-05', 1, 1),
('Thor', 'Mariana Costa', '2017-11-23', 0, 1),
('Bella', 'João Pereira', '2019-01-17', 1, 1),
('Rex', 'Fernanda Gomes', '2016-06-30', 0, 1),
('Mila', 'Lucas Rocha', '2021-03-14', 1, 1),
('Spike', 'Patrícia Lima', '2015-12-02', 0, 1),
('Nina', 'Ricardo Alves', '2018-08-21', 1, 1),
('Max', 'Juliana Barreto', '2019-07-09', 0, 1),
('Sasha', 'Pedro Fernandes', '2020-02-28', 1, 1);