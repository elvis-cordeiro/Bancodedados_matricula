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


insert into Produtos(Nome_produtos,Preco,Dia_cadastro,Quantidade_estoque,Fk_cnpj)
 values ("Teclado",54, now(),16,12345678910120);
 #selecionando tabela
select*from Produtos;
describe Produtos;
select Nome_produtos,Preco,Dia_cadastro,Quantidade_estoque,Fk_cnpj;

#mudando a função do atributo
update Produtos set Dia_cadastro = now()
where Id_produtos = 1; 

ALTER TABLE Produtos 
rename Dia_cadastro = Data_cadastro;

#modificando a função do atributo
ALTER TABLE Produtos
MODIFY Dia_cadastro DATETIME DEFAULT CURRENT_TIMESTAMP;