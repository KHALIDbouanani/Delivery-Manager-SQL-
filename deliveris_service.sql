-- on utilise la commande "SHOW databases" pour afficher tout les dases des données
SHOW databases;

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

-- on utilise le commande "DESCRIBE" pour afficher les données d'un tableau [champs, type de data] (une verification)

DESCRIBE courier;
DESCRIBE deliveries;

