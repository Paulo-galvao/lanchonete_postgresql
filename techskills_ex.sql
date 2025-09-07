-- drop schema techskills cascade;
CREATE SCHEMA IF NOT EXISTS techskills;

-- =======================
-- TABELAS
-- =======================
CREATE TABLE IF NOT EXISTS techskills.clientes(
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(11) NOT NULL,
    email VARCHAR(100),
    data_nasc DATE,
    data_cadastro TIMESTAMP DEFAULT now()
);

CREATE TABLE IF NOT EXISTS techskills.enderecos(
    id SERIAL PRIMARY KEY, 
    logradouro VARCHAR(150) NOT NULL,
    cep VARCHAR(8) NOT NULL,
    numero VARCHAR(10) NOT NULL,
    bairro VARCHAR(60) NOT NULL,
    complemento VARCHAR(100),
    referencia VARCHAR(200),
    cidade VARCHAR(100) NOT NULL,
    uf VARCHAR(2) NOT NULL
);

CREATE TABLE IF NOT EXISTS techskills.enderecos_cliente(
    client_id INTEGER NOT NULL,
    endereco_id INTEGER NOT NULL,
    tipo VARCHAR(30) NOT NULL CHECK(tipo in ('entrega', 'cobranca')),
    CONSTRAINT pk_enderecos_cliente PRIMARY KEY (client_id, endereco_id),
    CONSTRAINT fk_cliente FOREIGN KEY (client_id)
        REFERENCES techskills.clientes(id),
    CONSTRAINT fk_endereco FOREIGN KEY (endereco_id)
        REFERENCES techskills.enderecos(id)
);

CREATE TABLE IF NOT EXISTS techskills.pedido(
    id SERIAL PRIMARY KEY,
    client_id INTEGER NOT NULL,
    descricao VARCHAR(500),
    data_pedido TIMESTAMP NOT NULL,
    data_entrega TIMESTAMP NOT NULL,
    CONSTRAINT fk_cliente_pedido FOREIGN KEY (client_id)
        REFERENCES techskills.clientes(id)
);

CREATE TABLE IF NOT EXISTS techskills.itens(
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao VARCHAR(500),
    valor NUMERIC(10, 2) NOT NULL CHECK(valor >= 0),
    tempo_preparo INTERVAL,
    imagem VARCHAR(200)
);

CREATE TABLE IF NOT EXISTS techskills.item_pedido(
    item_id INTEGER NOT NULL,
    pedido_id INTEGER NOT NULL,
    quantidade INTEGER NOT NULL CHECK(quantidade > 0),
    CONSTRAINT pk_item_pedido PRIMARY KEY (item_id, pedido_id),
    CONSTRAINT fk_item FOREIGN KEY (item_id)
        REFERENCES techskills.itens(id),
    CONSTRAINT fk_pedidos FOREIGN KEY (pedido_id)
        REFERENCES techskills.pedido(id)
);


-- =======================
-- CLIENTES
-- =======================
INSERT INTO techskills.clientes (nome, cpf, email, data_nasc) VALUES
('Ana Souza', '12345678901', 'ana.souza@email.com', '1990-05-12'),
('Bruno Lima', '23456789012', 'bruno.lima@email.com', '1985-08-22'),
('Carla Ferreira', '34567890123', 'carla.f@email.com', '1992-01-15'),
('Daniel Santos', '45678901234', 'daniel.s@email.com', '1988-03-09'),
('Eduardo Oliveira', '56789012345', 'edu.oliveira@email.com', '1995-07-19'),
('Fernanda Rocha', '67890123456', 'fernanda.r@email.com', '1993-11-02'),
('Gabriel Martins', '78901234567', 'gabriel.m@email.com', '1987-06-25'),
('Helena Alves', '89012345678', 'helena.a@email.com', '1991-09-13'),
('Igor Costa', '90123456789', 'igor.c@email.com', '1994-02-28'),
('Juliana Mendes', '11223344556', 'juliana.m@email.com', '1989-12-05'),
('Lucas Ribeiro', '22334455667', 'lucas.r@email.com', '1996-04-17'),
('Mariana Pinto', '33445566778', 'mariana.p@email.com', '1992-10-30');


-- =======================
-- ENDEREÇOS
-- =======================
INSERT INTO techskills.enderecos (logradouro, cep, numero, bairro, complemento, referencia, cidade, uf) VALUES
('Rua das Flores', '01001000', '100', 'Centro', null, 'Próx. à praça', 'São Paulo', 'SP'),
('Av. Brasil', '22041001', '200', 'Copacabana', null, null, 'Rio de Janeiro', 'RJ'),
('Rua XV de Novembro', '80020010', '150', 'Centro', 'Ap 12', null, 'Curitiba', 'PR'),
('Rua das Palmeiras', '88015000', '80', 'Trindade', null, 'Esquina padaria', 'Florianópolis', 'SC'),
('Av. Independência', '90035010', '345', 'Cidade Baixa', null, null, 'Porto Alegre', 'RS'),
('Rua Bahia', '30160010', '22', 'Savassi', 'Bloco A', 'Shopping perto', 'Belo Horizonte', 'MG'),
('Rua Goiás', '74015010', '50', 'Setor Central', null, null, 'Goiânia', 'GO'),
('Av. Paulista', '01311000', '1000', 'Bela Vista', 'Conjunto 505', null, 'São Paulo', 'SP'),
('Rua Chile', '40020000', '60', 'Centro Histórico', null, 'Teatro próximo', 'Salvador', 'BA'),
('Rua Frei Caneca', '01307000', '25', 'Consolação', null, null, 'São Paulo', 'SP'),
('Rua Pernambuco', '30130010', '88', 'Funcionários', 'Ap 502', null, 'Belo Horizonte', 'MG'),
('Av. Goiás', '74900000', '145', 'Centro', null, 'Mercado Municipal', 'Goiânia', 'GO'),
('Rua João Pessoa', '90010010', '67', 'Centro', null, null, 'Porto Alegre', 'RS'),
('Rua das Laranjeiras', '22240003', '134', 'Laranjeiras', 'Casa 2', null, 'Rio de Janeiro', 'RJ'),
('Rua Ipiranga', '01046010', '222', 'Sé', null, null, 'São Paulo', 'SP'),
('Rua Rio Branco', '69010010', '99', 'Centro', null, null, 'Manaus', 'AM'),
('Av. Afonso Pena', '30130003', '3030', 'Centro', 'Ap 601', 'Próximo praça 7', 'Belo Horizonte', 'MG'),
('Rua da Aurora', '50050000', '150', 'Boa Vista', null, null, 'Recife', 'PE');

-- =======================
-- ENDEREÇOS POR CLIENTE
-- =======================
INSERT INTO techskills.enderecos_cliente VALUES (1, 1, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (1, 2, 'cobranca');
INSERT INTO techskills.enderecos_cliente VALUES (2, 3, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (3, 4, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (3, 5, 'cobranca');
INSERT INTO techskills.enderecos_cliente VALUES (4, 6, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (5, 7, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (5, 8, 'cobranca');
INSERT INTO techskills.enderecos_cliente VALUES (6, 9, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (7, 10, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (7, 11, 'cobranca');
INSERT INTO techskills.enderecos_cliente VALUES (8, 12, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (9, 13, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (10, 14, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (10, 15, 'cobranca');
INSERT INTO techskills.enderecos_cliente VALUES (11, 16, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (12, 17, 'entrega');
INSERT INTO techskills.enderecos_cliente VALUES (12, 18, 'cobranca');

-- =======================
-- ITENS (CARDÁPIO)
-- =======================
INSERT INTO techskills.itens (nome, descricao, valor, tempo_preparo, imagem) VALUES
('Pizza Margherita', 'Molho de tomate, mussarela e manjericão', 35.00, '00:20:00', 'pizza1.jpg'),
('Pizza Calabresa', 'Calabresa fatiada e cebola', 38.00, '00:25:00', 'pizza2.jpg'),
('Pizza Portuguesa', 'Presunto, ovos, ervilha e cebola', 42.00, '00:30:00', 'pizza3.jpg'),
('Lasanha Bolonhesa', 'Massa com molho à bolonhesa e queijo', 28.00, '00:40:00', 'lasanha.jpg'),
('Hambúrguer Clássico', 'Pão, carne, queijo e alface', 22.00, '00:15:00', 'burger.jpg'),
('Hambúrguer Bacon', 'Com bacon crocante', 25.00, '00:18:00', 'burger_bacon.jpg'),
('Salada Caesar', 'Alface, frango e molho especial', 20.00, '00:10:00', 'salada.jpg'),
('Refrigerante Lata', '350ml', 6.00, '00:02:00', 'refri.jpg'),
('Suco Natural', 'Suco de laranja natural', 8.00, '00:05:00', 'suco.jpg'),
('Água Mineral', '500ml', 4.00, '00:01:00', 'agua.jpg'),
('Sorvete Chocolate', '2 bolas', 12.00, '00:05:00', 'sorvete.jpg'),
('Pastel de Carne', 'Frito, recheado com carne moída', 10.00, '00:08:00', 'pastel.jpg'),
('Coxinha de Frango', 'Frango desfiado e catupiry', 8.00, '00:07:00', 'coxinha.jpg');

-- =======================
-- PEDIDOS AUTOMÁTICOS
-- =======================
DO $$
DECLARE
    i INT;
    cliente INT;
BEGIN
    FOR i IN 1..75 LOOP
        cliente := (1 + (random()*11)::int); -- cliente de 1 a 12
        INSERT INTO techskills.pedido (client_id, descricao, data_pedido, data_entrega)
        VALUES (
            cliente,
            'Pedido número ' || i,
            now() - (i || ' days')::interval,
            now() - (i || ' days')::interval + (random() * interval '1 day') -- adicionado random()
        );
    END LOOP;
END$$;

-- =======================
-- ITENS NOS PEDIDOS (aleatórios)
-- =======================
DO $$
DECLARE
    p RECORD;
    item INT;
    qtd INT;
BEGIN
    FOR p IN SELECT id FROM techskills.pedido LOOP
        -- adicionar de 1 a 3 itens por pedido
        FOR i IN 1..(1 + (random()*2)::int) LOOP
            item := (1 + (random()*12)::int); -- item de 1 a 13
            qtd := 1 + (random()*4)::int;     -- quantidade de 1 a 5
            INSERT INTO techskills.item_pedido (item_id, pedido_id, quantidade)
            VALUES (item, p.id, qtd)
            ON CONFLICT DO NOTHING;
        END LOOP;
    END LOOP;
end$$;

-- EXERCICIOS --

-- listar todos os clientes com seu endereço de entrega

select 
	c.nome, 
	e as endereco
from techskills.clientes c
join techskills.enderecos_cliente ec
on c.id = ec.client_id
join techskills.enderecos e
on ec.endereco_id = e.id
where tipo = 'entrega'
;

-- Listar todos os itens do pedido # 27 com suas quantidades;

select
	p.id as pedido_id,
	p.descricao,
	i.nome,
	i.descricao,
	ip.quantidade
from techskills.pedido p
join techskills.item_pedido ip
on p.id = ip.pedido_id
join techskills.itens i
on i.id = ip.item_id
where p.id = 27
;

-- Calcular o valor total do pedido #35;

select 
	p.id as pedido_id,
	sum(i.valor) as total_pedido
from techskills.pedido p
join techskills.item_pedido ip
on p.id = ip.pedido_id
join techskills.itens i 
on i.id = ip.item_id
where p.id = 35
group by p.id 
;

-- Criar uma lista com todos os pedidos e informações dos clientes dos pedidos que devem ser entregues na cidade de São Paulo;

select 
	p.descricao as pedido,
	c as clientes,
	i.descricao as item,
	e.cidade as cidade
from techskills.pedido p
join techskills.clientes c
on c.id = p.client_id
join techskills.enderecos_cliente ec
on ec.client_id = c.id
join techskills.enderecos e
on ec.endereco_id = e.id
join techskills.item_pedido ip
on p.id = ip.pedido_id
join techskills.itens i
on i.id = ip.item_id
where e.cidade =  'São Paulo'
;







	