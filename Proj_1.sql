-- criação do banco de dados para o cenário de E-commerce
create database e_commerce_RP;
use e_commerce_RP;

show tables;
-- Tabela identificação do cliente

create table Cliente(
		idCliente int auto_increment primary key,
        Nome varchar(20),
        Sobrenome varchar(20),
        CPF char(11) not null,
        constraint unique_cpf_client unique (CPF)
        )auto_increment = 1;

-- Tabela endereço do cliente
create table Endereço(
		idCliente int auto_increment primary key,
        Rua varchar(20) not null,
        Bairro varchar(20) not null,
        Cidade varchar(30) not null,
        Estado varchar (15) not null,
        CEP char(8) not null,
        constraint fk_endereço_cliente foreign key (idCliente) references cliente(idCliente)
	)auto_increment = 1;
    
    
    select * from Endereço;
	alter table Endereço modify Rua varchar (255);
    
create table Produtos(
		idProduto int auto_increment primary key,
        NomeProd varchar(255) not null,
	    Categoria enum ('Eletrônicos','Vestuário', 'Informática','Brinquedos','Alimentos','Móveis') not null,
        Avaliação float default 0,
        Dimensão varchar(12)
	)auto_increment = 1;
    
    
create table Pagamentos(
	idPGCliente int,
    id_Pagamento int,
    Tipo_Pagamento enum('Boleto','Cartão','PIX'),
    Limite_disponível float,
    primary key(idPGCliente, id_Pagamento),
    constraint fk_pgto_cliente foreign key (idPGCliente) references cliente(idCliente)
);
    
-- criar tabela pedido

create table Pedido(
		id_Pedido int auto_increment primary key,
        id_Ped_Cliente int,
        Status_Pedido enum ('Cancelado','Confirmado','Em processamento') default 'Em processamento',
        Descrição_Pedido varchar(255),
        Valor float default 10,
        constraint fk_pedido_cliente foreign key (id_Ped_Cliente) references cliente(idCliente)
)auto_increment = 1;
        
-- criar tabela estoque
create table Estoque_produto(
		Id_Prod_estoque int auto_increment primary key,
		Localização Varchar(255),
        Quantidade int default 0
)auto_increment = 1;

-- criar tabela fornecedor
create table Fornecedor(
		id_Fornecedor int auto_increment primary key,
		Nome_RazãoSocial Varchar(255) not null,
        CNPJ char (15)  not null,
        Telefone varchar(15) not null,
        constraint unique_fornecedor unique (CNPJ)
)auto_increment = 1;

-- criar tabela vendedor
CREATE TABLE vendedor (
	idVendedor int AUTO_INCREMENT primary key,
	Nome varchar(25) NOT NULL,
	Sobrenome varchar(25) NOT NULL,
	Apelido varchar(20),
	CNPJ varchar(15),
	CPF varchar(9),
	Localização varchar(255),
	Telefone char(11) not null,
	UNIQUE KEY unique_cnpj_vendedor (CNPJ),
	UNIQUE KEY unique_cpf_vendedor (CPF)
)auto_increment = 1;


-- criar tabela produtos vendedor
create table Produtos_Vendedor(
		idPV_Vendedor int,
		idPV_produto int,
		Prod_Quantidade int default 1,
        primary key (idPV_Vendedor, idPV_produto),
        constraint fk_prod_vendedor foreign key (idPV_Vendedor) references Vendedor(idVendedor),
        constraint fk_prod_produto foreign key (idPV_produto) references Produtos(IdProduto)
);

CREATE TABLE Pedidos_produtos (
  idPP_produto int NOT NULL,
  idPP_pedido int NOT NULL,
  PP_Quantidade int DEFAULT '1',
  PP_Status enum('Disponível','Indisponível') DEFAULT 'Disponível',
  PRIMARY KEY (idPP_produto,idPP_pedido),
  CONSTRAINT fk_prodpedido_produto FOREIGN KEY (idPP_produto) REFERENCES Produtos(idProduto),
  CONSTRAINT fk_prodpedido_pedido FOREIGN KEY (idPP_pedido) REFERENCES Pedido(id_Pedido)
  );

select * from cliente;

insert into cliente (Nome, Sobrenome, CPF) values
					('Cesar Leme','da Silva',12345678911),
                    ('Mariana','de Paula Machado',12378945622),
                    ('Roberto','Lima',45645645633),
                    ('Cristiano Aparecido','Souza',14725836944),
                    ('Silvana Maria','Rosenbawnl',15975345655),
                    ('Letícia','Ribeiro',11122233366),
                    ('Alberto Aparecido','Santos',78945612312);
                    
select * from endereço;

Insert into Endereço (idCliente, Rua, Bairro, Cidade, Estado, CEP) values
						('1', 'Rua Paulo Abreu, 25', 'Planejada', 'Salvador', 'Bahia',89436978),
                        ('2', 'Rua Alfredo Campos, 1007', 'Novo Mundo', 'Guarulhos', 'São Paulo',10932015),
                        ('3', 'Rua Tancredo Neves, 45', 'Jardim Bonança', 'Nova Odessa', 'Rio de Janeiro',36455032),
                        ('4', 'Rua 1, 72', 'Aliança', 'Ribeirão Preto', 'São Paulo',15788944),
                        ('5', 'Rua Tradição, 415', 'Jardim Brasil', 'Belo Horizonte', 'Minas Gerais',43415799),
                        ('6', 'Rua Pau Brasil, 10', 'Jardim das Orquideas', 'Floresta', 'Paraná',72055413),
                        ('7', 'Avenida Marechal Deodoro da Fonseca, 1990', 'Centro', 'Vitória', 'Espirito Santo',66991044);

select * from Produtos;
 
insert into Produtos (NomeProd, Categoria, avaliação, Dimensão) values
						('Teclado Gamer ProMax', 'Informática', '5',null),
                        ('Blusa Basicmodel', 'Vestuário', '2',null),
                        ('Geladeira Consul 480L Frost free', 'Eletrônicos', '4','200x80x100'),
                        ('Mesa Novadecor', 'Móveis', '3','180x80x140'),
                        ('Bicicleta FunKids', 'Brinquedos', '4',null),
                        ('Arroz Soberana 5kg', 'Alimentos', '1',null),
                        ('Impressora Multifuncional Showprint', 'Informática', '2',null);
                                
select * from Pedido;	
					
insert into Pedido (id_Ped_Cliente, Status_Pedido, Descrição_Pedido, Valor) values
							(1,default,'compra via aplicativo',89.00),
                            (2,default,'compra via aplicativo',49.90),
                            (3,'Confirmado','compra na loja',15.49),
                            (4,'Cancelado','compra via web site',349.90);
                            
select * from pedidos_produtos;                           
insert into pedidos_produtos(idPP_produto, idPP_pedido, PP_Quantidade, PP_Status) values
							(1,1,1,default),
                            (2,2,3,'Indisponível'),
                            (6,3,1,default),
                            (7,4,1,default);

select * from vendedor;						
insert into Vendedor (Nome, Sobrenome, Apelido, CNPJ, CPF, Localização, Telefone) values
						('Marcio','Souza','Mazinho', null,399399399,'Loja 1',11998887777),
                        ('Fabiana','Prado','Fabi',null,451452453,'Loja 2',21991234567),
                        ('Reginaldo Aparecido','Nascimento', null,30999888000101,null,'Loja 3',71988541010),
                        ('Edivania Maria','Machado','Di',null, 504082025,'Loja 4',88980251072);

select * from estoque_produto;
insert into estoque_produto (Localização, Quantidade) values
							('São Paulo', 1000),
                            ('Rio de Janeiro', 680),
                            ('Paraná', 415),
                            ('Bahia', 380),
                            ('Tocantins', 126);
 
 select * from fornecedor;
 insert into fornecedor (Nome_RazãoSocial, CNPJ, Telefone) values
					('Nova Tech Info',30725829000110,'1140021076'),
                    ('RBW Distribuídora Alimentos', 22034988000179,'11938992020'),
                    ('Bella Flor Confecções', 33940016000102, '11999121516'),
                    ('Alegria de Criança LTDA', 26915432000145, '11988167749'),
                    ('JJ Móveis e Eletro',44433324000112, '1138891541');
 
 
 select * from produtos_vendedor;
 insert into produtos_vendedor (idPv_Vendedor, idPV_produto, Prod_Quantidade) values
								(1,1,40),
								(2,2,15),
                                (1,7,28),
								(4,5,18);
                                
                                
-- Tabela clientes com endereço

select * from cliente;
select * from Endereço;

select concat (Nome, ' ', Sobrenome) as Nome_Completo, CPF, Rua, Bairro, Cidade, Estado, CEP from Cliente C, Endereço E 
		where (c.idCliente = e.idCliente)
        order by Nome_Completo;
        
select * from Cliente C JOIN Endereço E on c.idCliente = e.idCliente;

-- Tabela  clientes, seu pedido com valor e desconto

select idCliente, concat (Nome, ' ', Sobrenome) as Nome_Completo, CPF, Descrição_pedido, Status_pedido, valor, round(valor*0.05,2) as Desconto from Cliente c, Pedido ped where (c.idCliente = ped.id_Ped_Cliente);

-- Tabela vendedor e produtos vendedor

select * from vendedor;
select * from produtos;
select * from produtos_vendedor;

SELECT 
    v.idvendedor,
    CONCAT(v.Nome, ' ', v.Sobrenome) AS NomeCompleto,
    v.Localização,
    prv.idPV_produto,
    prv.Prod_Quantidade,
    pr.NomeProd,
    pr.Categoria
FROM vendedor v
JOIN produtos_vendedor prv ON v.idvendedor = prv.idpv_vendedor
JOIN produtos pr ON prv.idPV_produto = pr.idproduto;

SELECT 
    v.idvendedor,
    CONCAT(v.Nome, ' ', v.Sobrenome) AS NomeCompleto,
    v.Localização,
    prv.idPV_produto,
    pr.NomeProd,
    pr.Categoria,
    SUM(prv.Prod_Quantidade) AS TotalQuantidade
FROM vendedor v
JOIN produtos_vendedor prv 
    ON v.idvendedor = prv.idpv_vendedor
JOIN produtos pr 
    ON prv.idPV_produto = pr.idproduto
GROUP BY 
    v.idvendedor, v.Nome, v.Sobrenome, v.Localização,
    prv.idPV_produto, pr.NomeProd, pr.Categoria
HAVING SUM(prv.Prod_Quantidade) > 10;