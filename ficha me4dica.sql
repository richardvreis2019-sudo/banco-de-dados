drop database clinica;
 
CREATE DATABASE clinica;
use clinica;
 
CREATE TABLE pacientes (

    id INT NOT NULL AUTO_INCREMENT,

    nome VARCHAR(30) NOT NULL,

    nascimento DATE,

    sexo ENUM('M','F'),

    peso DECIMAL(5,2),

    nacionalidade VARCHAR(20) DEFAULT 'Brasil',

    PRIMARY KEY (id)

);
 
CREATE TABLE consultas (

    idconsulta INT NOT NULL AUTO_INCREMENT,

    especialidade VARCHAR(30) NOT NULL,

    descricao VARCHAR(50) NOT NULL,

    valor DECIMAL(6,2) NOT NULL,

    data_consulta DATE,

    PRIMARY KEY (idconsulta)

);
 
alter table pacientes add consulta_agendada int;
alter table pacientes
add foreign key(consulta_agendada)

references consultas(idconsulta);
 
insert into consultas(especialidade, descricao, valor, data_consulta)

values

('Fonoaudiologia', 'Avaliação auditiva', 350.00, '2026-03-10'),

('Dermatologia', 'Tratamento de pele', 250.00, '2026-03-15');
 
 
insert into pacientes(nome, nascimento, sexo, peso, nacionalidade, consulta_agendada)

values

('Juliana', '2005-03-15', 'F', 62.50, 'Brasil', 1),

('Jeferson', '1960-04-22', 'M', 85.00, 'Alemanha', 2),

('Jeniffer', '2006-02-17', 'F', 60.30, 'Brasil', 1);
 
select * from pacientes;

select * from consultas;
 
update pacientes set
nacionalidade = "Bolivia"
where id = 1;
 
update consultas set
especialidade = "Cardiologista"
where idconsulta = 2;
 
update consultas set
descricao = "Tratamento coração"
where idconsulta = 2;
 
delete from pacientes where id = 2;
 
select nome,peso from pacientes where peso > 60;

select nome,nacionalidade from pacientes where nacionalidade = "Brasi";

select nome,nacionalidade from pacientes where nacionalidade = "Italia";

select especialidade,valor from consultas where valor > 300;

delete from pacientes where id = 3;
 