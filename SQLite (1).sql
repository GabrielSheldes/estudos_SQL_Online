DROP TABLE IF EXISTS EmpregadoProjeto; 
DROP TABLE IF EXISTS Empregado; 
DROP TABLE IF EXISTS Projeto; 
DROP TABLE IF EXISTS Departamento; 
CREATE TABLE Departamento ( 
IdDepto INTEGER PRIMARY KEY, 
NomeDepto TEXT 
); 
CREATE TABLE Empregado ( 
IdEmpregado INTEGER PRIMARY KEY, 
Nome TEXT, 
Salario REAL, 
IdDepto INTEGER, 
FOREIGN KEY (IdDepto) REFERENCES Departamento(IdDepto) 
); 
CREATE TABLE Projeto ( 
IdProjeto INTEGER PRIMARY KEY, 
NomeProjeto TEXT, 
Orcamento REAL 
); 
CREATE TABLE EmpregadoProjeto ( 
IdEmpregado INTEGER, 
IdProjeto INTEGER, 
HorasTrabalhadas INTEGER, 
FOREIGN KEY (IdEmpregado) REFERENCES Empregado(IdEmpregado), 
FOREIGN KEY (IdProjeto) REFERENCES Projeto(IdProjeto) 
); 
INSERT INTO Departamento VALUES 
(10,'Financeiro'), 
(20,'RH'), 
(30,'TI'), 
(40,'Comercial'); 
INSERT INTO Empregado VALUES 
(1,'Ana',5000,10), 
(2,'Bruno',NULL,20), 
(3,'Carla',7000,30), 
(4,'Daniel',4000,30), 
(5,'Eva',4500,10), 
(6,'Fernando',3500,20), 
(7,'Gabriela',8000,30), 
(8,'Henrique',2800,40), 
(9,'Isabela',6200,40), 
(10,'João',5200,1); 
INSERT INTO Projeto VALUES 
(1,'Sistema ERP',50000), 
(2,'App Mobile',30000), 
(3,'Reestruturação Financeira',20000), 
(4,'Campanha Comercial',15000); 
INSERT INTO EmpregadoProjeto VALUES 
(1,3,40), 
(5,3,35), 
(10,3,30), 
(3,1,100), 
(4,1,80), 
(7,1,120), 
(3,2,60), 
(7,2,90), 
(8,4,50), 
(9,4,70);

SELECT * FROM Departamento;
SELECT * from Empregado;
SELECT nome, salario from Empregado;

/* Questões */

SELECT * from Empregado limit 5;



/* Questões */

SELECT * from Empregado ORDER by salario DESC;

SELECT salario, nome FROM Empregado;

SELECT * from Departamento limit 3;

SELECT salario from empregado 





SELECT nome, salario as pagode from Empregado;

select nome || ' trabalha na empresa.' as mensagem from Empregado;

SELECT 'Emp-' || idempregado as codigoFuncionario from Empregado;

SELECT * from Empregado where salario >= 2000;

select * from Empregado where salario >3000 and iddepto = 10;

select * from Empregado WHERE iddepto not in (10);

select * from Empregado where (idempregado = 10 or idempregado = 5) or (iddepto >= 2m and iddepto <= 100);

select * from Empregado where nome like 'j%'; /*like busca padrão de texto*/

select * from Empregado WHERE nome not like 'j%'; /* nega a busca do like e trás somente aqueles que são diferente*/

select * from Empregado where salario BETWEEN 2000 and 5000;  /* Between define o intervalo*/

select * from Empregado where iddepto in (10, 20, 30); /*IN lista os valores*/


/* Questões */

SELECT * from Empregado where salario > 5000;

SELECT * from Empregado where iddepto = 30;

SELECT * from Empregado where salario BETWEEN 3000 and 6000;

select * from Empregado where nome like 'A%';

select * from Empregado where iddepto not in (10);

select nome || ' Recebe ' || salario as mensagem from Empregado;


/* Operadores Lógicos*/

Select  nome, salario, 5*salario Bonus from Empregado;

SELECT nome, salario, 5*salario+100 bonus from Empregado;

select nome, salario, 5*(salario+100) Bonus from Empregado;

SELECT nome, salario, 1*(salario-100) Bonus from Empregado;



SELECT * from Empregado where salario is NULL;

SELECT nome, IFNULL (salario,0)*5 + 100 as total FROM Empregado;



/* Questões */

SELECT * from Empregado where salario is NULL;

SELECT nome, salario, 12*salario from Empregado;



/* Agrupamentos */

select COUNT (*) as TotalEmpregados from Empregado; /* count Conta quantos registros tem na tabela */

SELECT SUM(salario) as somaSalarios from Empregado; /*Soma e retorna o total dos registros */

SELECT AVG(salario) as MediaGeral from Empregado; /*Retorna a média dos salarios  */

SELECT MIN(salario) MenorSalario from Empregado; /* retorna o menor salario */

SELECT max(salario) MaiorSalario from Empregado; /* Retorna o maior salario */

SELECT iddepto, COUNT(*) as Total from Empregado GROUP by iddepto; /*  separa por grupos */

SELECT iddepto, COUNT(*) from Empregado GROUP by iddepto HAVING COUNT(*) > 5; /*Having filtra grupos com base em uma condição (Geralmente uma função  como Departamen*/





