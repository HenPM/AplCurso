create table estado(
	idestado serial primary key,
	 nomeestado varchar(100) not null,
	siglaestado varchar(2) not null
);

insert into estado(nomeestado, siglaestado)values ('São Paulo', 'SP');


create table cidade(
   idcidade serial primary key,
   nomecidade varchar(100),
   situacao varchar(02),
   idestado Integer

);

insert into cidade (nomecidade, situacao, idestado)values('Jales', 'A', 1);