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
	i.nome as item,
	c as cliente,
    p.data_entrega as data_de_entrega,
	e.cidade as cidade,
    ec.tipo as tipo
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
where e.cidade =  'São Paulo' and ec.tipo = 'entrega'
  order by p.id
;







	