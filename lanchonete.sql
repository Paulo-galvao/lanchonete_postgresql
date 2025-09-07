create schema lanchonete_lions;

create table lanchonete_lions.clientes(
	id serial primary key,
	nome varchar(100) not null,
	cpf varchar(11) not null unique,
	email varchar(100) unique,
	data_nasc timestamp default now()
);

CREATE TABLE lanchonete_lions.enderecos(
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

create table lanchonete_lions.enderecos_clientes(
	cliente_id INT NOT NULL,
    endereco_id INT NOT NULL,
    tipo VARCHAR(30) NOT NULL CHECK(tipo in('entrega', 'cobranca')),
    CONSTRAINT pk_enderecos_clientes PRIMARY KEY(cliente_id, endereco_id),
    CONSTRAINT fk_cliente FOREIGN KEY (cliente_id) REFERENCES lanchonete_lions.clientes(id),
    CONSTRAINT fk_endereco FOREIGN KEY (endereco_id) REFERENCES lanchonete_lions.enderecos(id)
);

select * from lanchonete_lions.clientes;

INSERT INTO lanchonete_lions.clientes (nome, cpf, email, data_nasc) VALUES
('Ana Souza', '12345678901', 'ana.souza@email.com', '1990-05-12'),
('Bruno Lima', '23456789012', 'bruno.lima@email.com', '1985-08-22'),
('Carla Ferreira', '34567890123', 'carla.f@email.com', '1992-01-15'),
('Daniel Santos', '45678901234', 'daniel.s@email.com', '1988-03-09'),
('Eduardo Oliveira', '56789012345', 'edu.oliveira@email.com', '1995-07-19');

select * from lanchonete_lions.enderecos;

INSERT INTO lanchonete_lions.enderecos (logradouro, cep, numero, bairro, complemento, referencia, cidade, uf) VALUES
('Rua das Flores', '01001000', '100', 'Centro', null, 'Próx. à praça', 'São Paulo', 'SP'),
('Av. Brasil', '22041001', '200', 'Copacabana', null, null, 'Rio de Janeiro', 'RJ'),
('Rua XV de Novembro', '80020010', '150', 'Centro', 'Ap 12', null, 'Curitiba', 'PR'),
('Rua das Palmeiras', '88015000', '80', 'Trindade', null, 'Esquina padaria', 'Florianópolis', 'SC'),
('Av. Independência', '90035010', '345', 'Cidade Baixa', null, null, 'Porto Alegre', 'RS');

select * from lanchonete_lions.enderecos_clientes;

INSERT INTO lanchonete_lions.enderecos_clientes VALUES (1, 1, 'entrega');
INSERT INTO lanchonete_lions.enderecos_clientes VALUES (1, 2, 'cobranca');
INSERT INTO lanchonete_lions.enderecos_clientes VALUES (2, 3, 'entrega');
INSERT INTO lanchonete_lions.enderecos_clientes VALUES (3, 4, 'entrega');
INSERT INTO lanchonete_lions.enderecos_clientes VALUES (3, 5, 'cobranca');

CREATE TABLE lanchonete_lions.itens(
    id Serial PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao VARCHAR(500),
    valor NUMERIC(10,2) NOT NULL,
    tempo_preparo INTERVAL,
    imagem VARCHAR(200)
);

CREATE TABLE lanchonete_lions.pedidos(
    id Serial PRIMARY KEY,
    cliente_id INT NOT NULL,
    descricao VARCHAR(500),
    data_pedido TIMESTAMP NOT NULL,
    data_entrega TIMESTAMP NOT NULL,
    CONSTRAINT fk_cliente FOREIGN KEY (cliente_id) REFERENCES lanchonete_lions.clientes(id)
);

CREATE TABLE lanchonete_lions.itens_pedidos(
    itens_id INT NOT NULL,
    pedidos_id INT NOT NULL,
    CONSTRAINT pk_itens_pedidos PRIMARY KEY(itens_id, pedidos_id),
    CONSTRAINT fk_itens FOREIGN KEY (itens_id) REFERENCES lanchonete_lions.itens(id),
    CONSTRAINT fk_pedidos FOREIGN KEY (pedidos_id) REFERENCES lanchonete_lions.pedidos(id)
);

delete from lanchonete_lions.itens_pedidos;

alter table lanchonete_lions.itens_pedidos add column quantidade integer not null check(quantidade > 0);

INSERT INTO lanchonete_lions.itens (nome, descricao, valor, tempo_preparo, imagem) VALUES
('Pizza Margherita', 'Molho de tomate, mussarela e manjericão', 35.00, '00:20:00', 'pizza1.jpg'),
('Pizza Calabresa', 'Calabresa fatiada e cebola', 38.00, '00:25:00', 'pizza2.jpg'),
('Pizza Portuguesa', 'Presunto, ovos, ervilha e cebola', 42.00, '00:30:00', 'pizza3.jpg'),
('Lasanha Bolonhesa', 'Massa com molho à bolonhesa e queijo', 28.00, '00:40:00', 'lasanha.jpg'),
('Hambúrguer Clássico', 'Pão, carne, queijo e alface', 22.00, '00:15:00', 'burger.jpg');

select * from lanchonete_lions.itens;

DO $$
DECLARE
    i INT;
    cliente INT;
BEGIN
    FOR i IN 1..75 LOOP
        cliente := (1 + (random()*4)::int); -- cliente de 1 a 12
        INSERT INTO lanchonete_lions.pedidos (cliente_id, descricao, data_pedido, data_entrega)
        VALUES (
            cliente,
            'Pedido número ' || i,
            now() - (i || ' days')::interval,
            now() - (i || ' days')::interval + (random() * interval '1 day') -- adicionado random()
        );
    END LOOP;
END$$;

-- DO $$
-- DECLARE
--     p RECORD;
--     item INT;
--     qtd INT;
-- BEGIN
--     FOR p IN SELECT id FROM lanchonete_lions.pedidos LOOP
--         -- adicionar de 1 a 3 itens por pedido
--         FOR i IN 1..(1 + (random()*2)::int) LOOP
--             item := (1 + (random()*4)::int); -- item de 1 a 13
--             qtd := 1 + (random()*4)::int;     -- quantidade de 1 a 5
--             INSERT INTO lanchonete_lions.itens_pedidos (item_id, pedido_id, quantidade)
--             VALUES (item, p.id, qtd)
--             ON CONFLICT DO NOTHING;
--         END LOOP;
--     END LOOP;
-- END$$; not working

INSERT INTO lanchonete_lions.itens_pedidos VALUES (1, 1, 3);
INSERT INTO lanchonete_lions.itens_pedidos VALUES (3, 3, 9);
INSERT INTO lanchonete_lions.itens_pedidos VALUES (2, 4, 2);
INSERT INTO lanchonete_lions.itens_pedidos VALUES (3, 2, 1);
INSERT INTO lanchonete_lions.itens_pedidos VALUES (3, 1, 12);

select * from lanchonete_lions.itens_pedidos;
select * from lanchonete_lions.pedidos;

-- EXERCICIOS --

-- listar todos os clientes com seu endereço de entrega

select 
	c.nome, 
	e.logradouro, 
	e.numero,
	e.bairro,
	e.referencia,
	ec.tipo
from lanchonete_lions.clientes c
join lanchonete_lions.enderecos_clientes ec
on c.id = ec.cliente_id
join lanchonete_lions.enderecos e
on ec.endereco_id = e.id
where tipo = 'entrega'
;



-- Listar todos os itens do pedido # 27 com suas quantidades;

select * from lanchonete_lions.pedidos where id = 27;

select
	p.id as pedido_id,
	p.descricao,
	p.cliente_id as cliente,
	i.id as item_id,
	i.nome,
	i.descricao,
	ip.quantidade,
	i.valor
from lanchonete_lions.pedidos p
join lanchonete_lions.itens_pedidos ip
on p.id = ip.pedidos_id
join lanchonete_lions.itens i
on i.id = ip.itens_id
where p.id = 1
;



-- Calcular o valor total do pedido #35;

select * from lanchonete_lions.itens_pedidos;
select * from lanchonete_lions.pedidos  where cliente_id = 1;
select * from lanchonete_lions.itens;

select 
	p.id as pedido_id,
	sum(i.valor) as total_pedido
from lanchonete_lions.pedidos p
join lanchonete_lions.itens_pedidos ip
on p.id = ip.pedidos_id
join lanchonete_lions.itens i 
on i.id = ip.itens_id
where p.id = 1
group by p.id 
;

-- Criar uma lista com todos os pedidos e informações dos clientes dos pedidos que devem ser entregues na cidade de São Paulo;

select * from lanchonete_lions.enderecos_clientes;


-- correto e completo porem sem pedido
select 
	p as pedidos,
	c as clientes,
	e as endereco
from lanchonete_lions.itens_pedidos ip
join lanchonete_lions.pedidos p
on p.id = ip.pedidos_id
join lanchonete_lions.clientes c
on c.id = p.cliente_id
join lanchonete_lions.enderecos_clientes ec
on ec.cliente_id = c.id
join lanchonete_lions.enderecos e
on ec.endereco_id = e.id
where e.cidade =  'São Paulo'
;

-- versão funcionando
select 
	p as pedidos,
	c as clientes,
	e as endereco
from lanchonete_lions.pedidos p
join lanchonete_lions.clientes c
on c.id = p.cliente_id
join lanchonete_lions.enderecos_clientes ec
on ec.cliente_id = c.id
join lanchonete_lions.enderecos e
on ec.endereco_id = e.id
where e.cidade =  'São Paulo'
;

select 
	p as pedidos,
	c as clientes
from lanchonete_lions.pedidos p
join lanchonete_lions.clientes c
on c.id = p.cliente_id
join lanchonete_lions.enderecos_clientes ec
on ec.cliente_id = c.id
join lanchonete_lions.enderecos e
on ec.endereco_id = e.id
where e.cidade =  'São Paulo'
;










