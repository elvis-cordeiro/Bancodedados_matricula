create table Produtos(

/* Chave Primária */
Id_produtos int AUTO_INCREMENT not null primary key,
Nome_produtos varchar (30),
Preco decimal (10,2),
Dia_cadastro datetime,
Quantidade_estoque int,
/* Chaves estrangeiras */
Fk_cnpj char (14),
foreign	key (Fk_cnpj) references loja (cnpj)
);


insert into Produtos(Nome_produtos,Preco,Quantidade_estoque,cnpj)
 values ("Placa de video",2200,13,12345678910120);
 
select*from Produtos;
describe Produtos;
select Nome_produtos,Preco,Dia_cadastro,Quantidade_estoque,Fk_cnpj;

update Produtos set Fk_cnpj = 12345678910120
where Id_produtos = 2; 
