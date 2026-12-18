-- on utilise la commande "SHOW databases" pour afficher tout les dases des données
SHOW databases;

drop database IF EXISTS delivery_service;

CREATE database IF NOT EXISTS delivery_service;

-- on utilise la commande "USE" suivi par le nom du database dont on doit l'utiliser (dans cette cas on a "delivery_service")
use delivery_service;

-- pour créer un tableau dans une base de donnée on utilise "CREATE",mais aprés on doit verifier si le tableau existe déja pour eviter l'erreur "le tableau existe déjà"
CREATE table IF NOT EXISTS courier (


    id int primary key unique auto_increment,
    name varchar(100) not null,
    phone varchar(100) not null,
    vehicle_type varchar(50) check (vehicle_type in ('car','motorcycle')) not null,
    description varchar(150) null
);

CREATE table IF NOT EXISTS deliveries (


    id int primary key unique auto_increment,
    courier_id int,
    order_reference varchar(50) unique not null,
    description varchar(150) not null,
    amount decimal(10,2) check(amount>=0) not null,
    status varchar(50) check(status in ('pending','delivered')) not null,
    delivery_date date not null,
    FOREIGN KEY (courier_id) REFERENCES courier(id)
);

-- on utilise le commande "DESCRIBE" pour afficher les informations d'un tableau [champs, type de data] (une verification)
DESCRIBE courier;
DESCRIBE deliveries;

-- on utilise le commande "INSERT INTO" pour inserer des données dans un tableau
INSERT INTO courier (name, phone, vehicle_type, description) 
VALUES
('Youssef El Amrani', '0612345678', 'car','Experienced driver, city center'),
('Fatima Zahra Benali', '0623456789', 'motorcycle', 'Fast delivery, small packages'),
('Omar Tazi', '0634567890', 'car','Large vehicle, handles bulky orders'),
('Salma Idrissi', '0645678901', 'motorcycle', NULL),
('Karim Benjelloun', '0656789012', 'car','Night shift specialist'),
('Nadia Chraibi', '0667890123', 'motorcycle', 'Weekend deliveries'),
('Khalid Bouanani', '0667899923', 'motorcycle', 'Weekend deliveries');

INSERT INTO deliveries (courier_id, order_reference, description, amount, status, delivery_date) 
VALUES
(4,'ORD-016','Grocery bag',75.00,'delivered','2026-01-03'),
(1,'ORD-001','Electronics package',150.00,'delivered','2026-01-05'),
(2,'ORD-006','Small parcel documents',15.00,'delivered','2026-01-08'),
(6,'ORD-026','Running shoes',95.00,'delivered','2026-01-10'),
(3,'ORD-011','Furniture - chair',180.00,'delivered','2026-01-12'),
(5,'ORD-021','Computer monitor',280.00,'delivered','2026-01-15'),
(1,'ORD-002','Clothing order',89.50,'delivered','2026-01-18'),
(4,'ORD-017','Fresh produce',40.00,'delivered','2026-01-20'),
(2,'ORD-007','Cosmetics set',60.25,'delivered','2026-01-25'),
(6,'ORD-027','Backpack',60.00,'delivered','2026-01-28'),
(3,'ORD-012','Refrigerator',899.99,'delivered','2026-01-30'),
(5,'ORD-022','Printer',199.99,'delivered','2026-02-01'),
(1,'ORD-003','Books bundle',45.00,'delivered','2026-02-02'),
(4,'ORD-018','Bakery items',18.75,'delivered','2026-02-07'),
(2,'ORD-008','Phone accessories',35.00,'pending','2026-02-11'),
(3,'ORD-013','Washing machine',650.00,'pending','2026-02-14'),
(6,'ORD-028','Winter jacket',140.00,'pending','2026-02-16'),
(5,'ORD-023','Office chair',165.00,'pending','2026-02-18'),
(1,'ORD-004','Kitchen appliance',320.75,'pending','2026-02-20'),
(4,'ORD-019','Flower bouquet',55.00,'pending','2026-02-22'),
(2,'ORD-009','Jewelry box',450.00,'delivered','2026-02-28'),
(3,'ORD-014','Mattress',420.00,'delivered','2026-03-01'),
(5,'ORD-024','Desk lamp',30.00,'delivered','2026-03-05'),
(6,'ORD-029','Watch',275.00,'delivered','2026-03-08'),
(1,'ORD-005','Sports equipment',210.00,'delivered','2026-03-10'),
(4,'ORD-020','Pet food',90.00,'delivered','2026-03-12'),
(2,'ORD-010','Prescription medicine',22.50,'delivered','2026-03-15'),
(3,'ORD-015','TV stand',135.50,'delivered','2026-03-22'),
(5,'ORD-025','External hard drive',110.00,'delivered','2026-03-25'),
(6,'ORD-030','Sunglasses',85.00,'delivered','2026-03-28');

-- on utilise le commande "SELECT * FROM" pour afficher tout les données d'un tableau
select * from courier;
select * from deliveries;

-- on utilise le commande "UPDATE" pour modifier les données d'un tableau
update deliveries 
set description = 'Updated description', amount = 100.00, status = 'pending', delivery_date = '2026-02-15'
where id = 1;

-- on utilise le commande "DELETE FROM" pour supprimer les données d'un tableau
delete from deliveries
where id = 2;

-- on utilise le commande "SELECT" pour afficher les données d'un tableau selon des conditions
select * from deliveries;

-- on utilise le commande "WHERE" pour filtrer les données d'un tableau selon des conditions
select * from deliveries where status = 'pending';

select * from deliveries where status = 'delivered';

select * from deliveries where amount > 500.00;

-- on utilise le commande "BETWEEN" pour filtrer les données d'un tableau selon une plage de valeurs
select * from deliveries where delivery_date between '2026-01-01' and '2026-02-01';

select * from deliveries where courier_id = 1;

-- on utilise le commande "LIKE" pour filtrer les données d'un tableau selon un motif
select * from deliveries where description like ('%chair%');

-- on utilise le commande "ORDER BY" pour trier les données d'un tableau
select * from deliveries order by delivery_date desc;

select * from deliveries order by amount asc;

-- on utilise le commande "LIMIT" pour limiter le nombre de résultats retournés par une requête
select * from deliveries order by amount desc limit 5;

select * from deliveries order by delivery_date desc limit 10;


-- on utilise le commande "SUM" pour calculer la somme des valeurs d'une colonne
select sum(amount) as total_amount from deliveries;

-- on peut aussi utiliser la commande "SUM" avec une condition pour calculer la somme des valeurs d'une colonne selon une condition
select sum(amount) as total_amount from deliveries where status = 'delivered';

select sum(amount) as total_amount from deliveries where status = 'pending';

-- on utilise le commande "COUNT" pour compter le nombre de lignes d'une table
select count(*) as total_deliveries from deliveries;

-- on utilise le commande "AVG" pour calculer la moyenne des valeurs d'une colonne, "ROUND" pour arrondir le résultat à 2 décimales
select round(avg(amount), 2) as average_amount from deliveries;

-- on utilise le commande "MAX" pour trouver la valeur maximale d'une colonne
select max(amount) as max_amount from deliveries;

-- on utilise le commande "MIN" pour trouver la valeur minimale d'une colonne
select min(amount) as min_amount from deliveries;

-- on utilise le commande "SUM" avec une condition pour calculer la somme des valeurs d'une colonne selon une plage de dates
select sum(amount) as total_amount_du_mois_de_février from deliveries where delivery_date between '2026-02-01' and '2026-02-28';

select count(*) as total_deliveries_du_mois_de_février from deliveries where delivery_date between '2026-02-01' and '2026-02-28';

-- on utilise le commande "GROUP BY" pour regrouper les données d'un tableau selon une colonne
SELECT courier.name, count(deliveries.id) as total_deliveries 
FROM courier 
LEFT JOIN deliveries on courier.id = deliveries.courier_id 
GROUP BY courier.id;

SELECT courier.name, deliveries.courier_id
FROM courier
INNER JOIN deliveries ON courier.id = deliveries.courier_id
WHERE deliveries.status = 'pending'
GROUP BY deliveries.status;

SELECT name,sum(amount) AS total_amount 
FROM courier 
INNER JOIN deliveries ON courier.id = deliveries.courier_id
GROUP BY courier.name;

SELECT courier.name, count(deliveries.status) as total_deliveries 
FROM courier 
LEFT JOIN deliveries on courier.id = deliveries.courier_id 
WHERE deliveries.status = 'delivered'
GROUP BY courier.name;

-- on utilise le commande "HAVING" pour filtrer les données d'un tableau selon une condition sur une fonction d'agrégation
SELECT name,sum(amount) AS total_amount 
FROM courier 
INNER JOIN deliveries ON courier.id = deliveries.courier_id
GROUP BY courier.name
HAVING total_amount >= 500;

-- on utilise le commande "MONTH" pour extraire le mois d'une date et "LIMIT 1" pour afficher uniquement le résultat le plus élevé
SELECT
    MONTH(delivery_date) AS mois,
    SUM(amount)          AS montant_total
FROM deliveries
GROUP BY mois
ORDER BY montant_total DESC
LIMIT 1;

-- on utilise le commande "AVG" dans une sous-requête pour comparer le montant de chaque livraison à la moyenne des livraisons
SELECT *
FROM deliveries
WHERE amount > (SELECT AVG(amount) FROM deliveries)
ORDER BY amount DESC;

-- on utilise le commande "IN" pour filtrer les données d'un tableau selon plusieurs valeurs et "MONTH" pour extraire le mois d'une date
SELECT
    MONTH(delivery_date) AS mois,
    SUM(amount)          AS montant_total
FROM deliveries
WHERE MONTH(delivery_date) IN (1, 2)
GROUP BY MONTH(delivery_date)
ORDER BY mois;