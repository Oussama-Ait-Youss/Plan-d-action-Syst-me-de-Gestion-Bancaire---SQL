


CREATE DATABASE IF NOT EXISTS system_de_gestion_bancaire
use system_de_gestion_bancaire;


-- ------------------------------
-- 2. Base de données & SQL
-- A.1 Structure et Manipulation
-- ------------------------------

CREATE TABLE client(
    id int primary key auto_increment,
    nom varchar(50),
    prenom varchar(50),
    telephone varchar(20),
    conseiller_id int,
    foreign key (conseiller_id) references conseiller(id)
)
CREATE TABLE compte(
    id int primary key auto_increment,
    iban varchar(50) unique,
    solde decimal(2,2),
    C_type enum('courant','epargne') ,
    client_id int,
    foreign key (client_id) references client(id)
)

CREATE TABLE transaction(
    id int primary key auto_increment,
    montant decimal(2,2),
    tran_date date,
    Compte_id int,
    foreign key (Compte_id) references compte(id)
);

CREATE TABLE conseiller(
    id int primary key auto_increment,
    matricule varchar(20) unique,
    nom varchar(20)
);


-- ----------------------
-- A.2 3 requetes select
-- ----------------------

INSERT INTO conseiller (matricule) value ('ABC23-90');
INSERT INTO client (nom,prenom,telephone) value ('ait youss','oussama','0123456789');
INSERT INTO compte (iban,solde,C_type) value ('ABC23','1000.10','courant');

-- ----------------------
-- A.3 Écrivez 3 requêtes SELECT
-- ----------------------

select * from transaction;
select nom from client;
select * from compte where C_type = 'epargne';

-- ----------------------
-- A.4 Écrivez 3 requêtes UPDATE 
-- ----------------------

UPDATE client
SET telephone = '911' 
WHERE id = 1

UPDATE compte 
SET solde = '900.12'
WHERE id = 12

UPDATE conseiller 
SET nom = 'mostapha'
WHERE id = 3

-- ----------------------
-- A.5 Écrivez 3 requêtes DELETE 
-- ----------------------

DELETE FROM transaction 
WHERE id = 2

DELETE FROM compte 
WHERE id = 2

DELETE FROM client 
WHERE id = 2


-- ----------------------
-- A.6 Écrivez 3 requêtes ALTER TABLE 
-- ----------------------


ALTER TABLE client 
ADD addresse varchar(50)

ALTER TABLE compte 
SET solde varchar(4)

ALTER TABLE compte 
ADD status enum('active','desactive','bloque')


-- ----------------------
-- A.7 Écrivez la commande pour supprimer la table Conseiller. 
-- ----------------------

DROP TABLE conseiller;



-- B. Requêtes Spécifiques (Obligatoires) 
-- Niveau Simple (Sélection et Filtre) : 


-- B.1. Afficher le nom et prénom de tous les clients classés par ordre alphabétique. 


select nom, prenom from client order by nom;


-- B.2. Lister tous les comptes dont le solde est supérieur à 5000 €. 

select * from compte where solde > 5000;

-- B.3. Afficher les IBAN des comptes de type "Épargne". 
 
 select iban from compte where C_type = 'epargne';

-- B.4. Récupérer les transactions effectuées entre le 01/01/2024 et le 31/12/2024. 

select * from transaction tran_date between '2024-01-01' and '2024-12-32'


-- B.5. Afficher le numéro de téléphone du client ayant l'ID numéro 10. 

select telephone from client where id = 10;

-- Niveau Moyen (Jointures) : 

-- 1. Afficher le nom du client en face de chaque numéro d'IBAN (2 tables). 

select client.nom, compte.iban
from client 
JOIN compte ON client.id = compte.client_id


-- 2. Lister toutes les transactions (montant et date) appartenant au client "Jean Dupont" 


select transaction.montant
from transaction
join compte on compte.id = transactions.Compte_id
join client on client.id = compte.client_id
where CONCAT(client.nom,' ',client.prenom) = 'Jean Dupont'

-- 3. Afficher la liste des clients gérés par le conseiller dont le matricule est 'C001'. 


select client.*
from conseiller 
join client on client.conseiller_id = conseiller.id
where conseiller.matricule = 'C001'


-- 4. Lister les comptes (IBAN) ayant effectué au moins une transaction d'un montant supérieur à 1000 €.

select compte.*
from compte
join transaction on transaction.Compte_id = compte.id
where compte.iban > 1000;

-- 5. Afficher les noms des clients qui possèdent un compte de type "Courant". 

select client.*
from client
join compte on compte.client_id = client.id
where compte.C_type = 'courant';

-- Niveau Avancé (Calculs et Agrégations) : 


-- 1. Afficher le solde total cumulé de tous les comptes de la banque. 

select sum(solde) as solde_total
from compte

-- 2. Calculer la moyenne des montants des transactions pour le compte 'FR76...'. 

select avg(transaction.montant)
from transaction
join compte on transaction.Compte_id = compte.id
where compte.iban = 'FR76' 

-- 3. Afficher le nombre de comptes ouverts par chaque client (Grouper par client). 

select count(compte.*),client.nom
from compte
join client on compte.client_id = client.id
group by client.id


-- 4. Afficher le nom du client qui possède le solde total (somme de ses comptes) le plus élevé. 

select client.nom,sum(compte.solde) as montant_total
from client
join compte on compte.client_id = client.id
group by client.id
order by montant_total desc

-- 5. Calculer la somme des transactions par mois pour l'année en cours. 

select sum(transactions.montant)
from transactions
where year(tran_date) 
group by month(tran_date)



-- 3. Théorie (Questions à réponse courte) 
-- Programmation Orientée Objet 


-- 1. (F) Qu'est-ce qu'une propriété dans une classe ? 

- les propriete dans une classe est une variables qui definie a l'antterieur d'une class, elle stocker les caracteristique de l'object.

-- 2. (F) À quoi sert le mot-clé new ?

- pour creer une instance. 

-- 3. (F) Pourquoi utilise-t-on des getters et des setters ? 

- pour acceder a une propriete private, modifier, afficher.

-- 4. (F) Comment définit-on une constante à l'intérieur d'une classe ? 


pour declare une constante a l'intérieur d'une classe, en utilise le most clee "const" acceder par Facture::tva.

-- 5. (F) Quel est le symbole utilisé pour accéder à une méthode d'objet en PHP ? 

pour acceder a une methode d'object en php on utilise : ->


-- 6. (M) Expliquez le principe de l'Héritage. 

L'heritage ce permete de creer une classe(enfant) a partir d'une classe (parent) existant. la classe Enfant recupere automaticment les caracteristique les methode de classe parent, et aussi ajouter ses proprities et ses methods

-- 7. (M) Qu'est-ce qu'une méthode statique ? 

C'est une methode qu'on peut appeler sans creer d'objet (

















