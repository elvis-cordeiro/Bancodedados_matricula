#CRIAÇÃO DO BANCO DE DADOS BD_VEBDAS - TLB II
create database bd_vendas;

/*
HABILITANDO O BANCO DE DADOS PARA USO
*/
use bd_vendas;

/*
CRIAÇÃO DA TABELA DE PRODUTOS
*/

create table tbl_produto (
	cod_produto int unsigned auto_increment,
    nome_produto varchar (100) not null,
    desc_produto varchar (100) not null,
    unid_medida varchar (2) not null,
    estoque_atual int default 0,
    estoque_min int default 0,
    estoque_max int default 0,
    valor decimal(10,2) not null,
    primary key (cod_produto));

create table tbl_endereco (
	id int(10) not null,
    cep int(9) not null,
    logadouro varchar(90) not null,
    bairro varchar(50) not null,
    cidade varchar(50) not null,
    estado char(2) not null,
    constraint pk_endereco primary key (cep)
);

create table  tbl_cliente(
	cod_cliente int unsigned auto_increment,
    nome_cliente varchar(45) not null,
    cpf  varchar(11) default '',
    data_nasc date,
    cep int (9) default 0,
    numero  varchar (10) default '',
    complemento varchar(20) default'',
    primary key (cod_cliente),
    constraint foreign key fk_cliencep (cep) references tbl_endereco(cep)
);

/*
CRIAÇÃO DE TABELA PEDIDOS 
*/
create table tbl_pedidos(
	cod_pedido int unsigned auto_increment,
    data_pedido date,
    data_entrega date, 
    cod_cliente int unsigned not null,
    primary key (cod_pedido),
    constraint fk_cliente foreign key (cod_cliente)
    references tbl_cliente (cod_cliente)
);

/*
CRIAÇÃO DE TABELA DE ITENS DO PEDIDO
*/
create table tbl_itempedido(
	qtade int unsigned not null,
    i_cod_pedido int unsigned not null, 
    i_cod_produto int unsigned not null,
    i_valor decimal(10,2) not null,
    constraint fk_pedido1 foreign key (i_cod_pedido)
	references tbl_pedidos (cod_pedido),
	constraint fk_tblproduto1
    foreign key (i_cod_produto)
    references tbl_produto (cod_produto)
        );
    

