# Delivery Manager

## 1. Contexte du projet

Delivery Manager est un projet de gestion des livraisons qui permet d'enregistrer les livreurs, de leur associer des commandes et de suivre l'état de chaque livraison.

L'objectif est de concevoir une base de données fiable pour organiser les informations et faciliter la gestion des livraisons, avec des données réalistes et des requêtes SQL pour consulter les commandes et analyser l'activité du service.

---

## 2. Technologies utilisées

- **MySQL** — Système de gestion de base de données relationnelle, simple et très utilisé
- **Git / GitHub** — Versionner et partager le projet

---

## 3. Fichier du projet

Le projet est organisé dans **un seul fichier SQL** qui contient toutes les étapes :

```
Delivery-Manager/
├── delivery_manager.sql     # Création, données et requêtes
└── README.md                # Présentation du projet
```

---

## 4. Diagramme ERD

![ERD](ERD.jpg)


---

## 5. Travail réalisé

### 5.1 Création

Création de la base `delivery_service` et des tables `courier` puis `deliveries`, avec clés primaires, clé étrangère et contraintes (`NOT NULL`, `UNIQUE`, `CHECK`, `DEFAULT`, `AUTO_INCREMENT`).

### 5.2 Données

- insertion de 7 livreurs et 30 livraisons ;
- `UPDATE` (modifier une livraison) et `DELETE` (supprimer une livraison), toujours avec `WHERE`.

### 5.3 Recherche et filtrage

- J'ai effectué une recherche de toutes les livraisons enregistrées (`SELECT *`).
- J'ai effectué une recherche des livraisons en attente uniquement (`WHERE status = 'pending'`).
- J'ai effectué une recherche des livraisons effectuées uniquement (`WHERE status = 'delivered'`).
- J'ai effectué une recherche des livraisons dont le montant dépasse 500 DH (`WHERE amount > 500`).
- J'ai effectué une recherche des livraisons effectuées entre deux dates (`WHERE` + `BETWEEN`).
- J'ai effectué une recherche des livraisons associées à un livreur précis (`WHERE courier_id = 1`).
- J'ai effectué une recherche des livraisons dont la description contient un mot précis (`LIKE '%chair%'`).
- J'ai effectué une recherche des livraisons triées par date ou par montant (`ORDER BY`).
- J'ai effectué une recherche des 5 livraisons ayant les montants les plus élevés (`ORDER BY amount DESC` + `LIMIT 5`).
- J'ai effectué une recherche des 10 dernières livraisons enregistrées (`ORDER BY delivery_date DESC` + `LIMIT 10`).

### 5.4 Statistiques

- J'ai calculé le montant total de toutes les livraisons (`SUM(amount)`).
- J'ai calculé le montant total des livraisons effectuées (`SUM` + `WHERE status = 'delivered'`).
- J'ai calculé le montant total des livraisons en attente (`SUM` + `WHERE status = 'pending'`).
- J'ai calculé le nombre total de livraisons (`COUNT(*)`).
- J'ai calculé le montant moyen des livraisons (`AVG(amount)` avec `ROUND`).
- J'ai déterminé le montant le plus élevé (`MAX(amount)`).
- J'ai déterminé le montant le moins élevé (`MIN(amount)`).
- J'ai calculé le total et le nombre de livraisons effectuées pour le mois de février (`SUM`, `COUNT`, `BETWEEN`).

### 5.5 Requêtes avancées

- J'ai affiché pour chaque livreur le nombre de ses livraisons (`LEFT JOIN` + `GROUP BY`) afin d'inclure les livreurs sans livraison.
- J'ai identifié les livreurs n'ayant effectué aucune livraison (`LEFT JOIN` + `IS NULL`).
- J'ai calculé le montant total des livraisons par livreur (`SUM` + `GROUP BY`).
- J'ai identifié les livreurs dont le montant total dépasse 500 DH (`HAVING`).
- J'ai identifié le mois pendant lequel le montant total des livraisons était le plus élevé (`MONTH` + `ORDER BY` + `LIMIT 1`).
- J'ai affiché les livraisons dont le montant est supérieur à la moyenne des livraisons (`AVG` dans une sous-requête).
- J'ai comparé le montant total des livraisons entre deux mois différents (`MONTH` + `IN` + `GROUP BY`).
