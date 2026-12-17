# Base de donnee pour le covoiturage

Auteur: Fresnel Foguimgang kemloh DA:2440103

## Description générale

### Contexte et objectifs de la base de données

- Le covoiturage permet à des conducteurs qui font déjà un déplacement d'offrir les places libres de leur véhicule
à des passagers qui vont dans la même direction.Les passagers paient un montant defini par le conducteur pour pouvoir
profiter du voyage. Les applications de covoiturage met en relation les conducteurs et les passagers en occurence
amigo express dont je m'inspirerai pour la creation de ma base de donnee.
- Conserver les évaluations pour mesurer la fiabilité des conducteurs et des passagers.Produire des statistiques .
Conserver les réservations et leurs paiements.Permettre de publier des trajets et de savoir combien de places sont encore libres.
Conserver les informations de tout les utilisateurs.

### Description des principales fonctionnalités à supporter

- nscription des utilisateurs : un utilisateur crée un compte avec ses coordonnées. Le même compte sert pour conduire et pour voyager comme passager.
- Gestion des véhicules : un conducteur enregistre un ou plusieurs véhicules
- Publication de trajets : un conducteur offre un trajet d'une ville de départ vers une ville d'arrivée, à une date et une heure données, avec un nombre de places et un prix par place.
- Préférences de trajet : le conducteur indique les options de son trajet
- Réservation : un passager réserve une ou plusieurs places sur un trajet.La réservation peut etre en attente, confirmée, annulée, en gros elle a un status.
- Paiement : une réservation confirmée est payée selon un mode de paiement 
- Évaluations : après un trajet, un utilisateur peut noter et commenter un autre utilisateur qui a participé au même trajet.
- Historique et statistiques : consulter les trajets passés d'un utilisateur, et sa note moyenne.

### Identification des principales entités et leurs associations

* Principales entités

-  Utilisateur: Personne inscrite à l'application, peut etre conducteur et/ou passager.
-  Véhicule: Auto appartenant à un utilisateur et utilisée pour les trajets
-  Ville: Lieu de départ ou d'arrivée d'un trajet
-  Trajet: Voyage offert par un conducteur à une date et une heure données par l'utilisateur.
-  Réservation: Emit par un passager pour une ou plusieurs places sur un trajet
-  Paiement: Paiement associé à une réservation
-  Évaluation: Note et commentaire laissés par un utilisateur sur un autre
-  Préférence: Option qui s'applique à un trajet (non-fumeur, animaux, grande ou petite valise,etc.)

* Associations

- Un utilisateur possede zéro ou plusieurs véhicules ; un véhicule appartient à un seul utilisateur.
- Un utilisateur offre zéro ou plusieurs trajets ; un trajet a un seul conducteur.
- Un trajet utilise un seul véhicule ; un véhicule peut servir à plusieurs trajets.
- Un trajet part d'une ville et arrive à une ville ; une ville peut être le départ ou l'arrivée de plusieurs
  trajets.
- Un utilisateur fait zéro ou plusieurs réservations ; une réservation appartient à un seul passager.
- Un trajet reçoit zéro ou plusieurs réservations ; une réservation concerne un seul trajet.
- Une réservation est réglée par zéro ou un paiement ; un paiement porte sur une seule réservation.
- Une évaluation est écrite par un utilisateur,a un autre utilisateur et concerne un trajet.
- Un trajet a zéro ou plusieurs préférences ; une préférence peut s'appliquer à plusieurs trajets

## Modele logique

@startuml covoiturage_logique
skinparam classIconStyle true
skinparam linetype ortho
hide empty methods
hide empty fields

entity Utilisateur {
    * id_utilisateur : INT
    --
    * nom : VARCHAR
    * prenom : VARCHAR
    * courriel : VARCHAR
    *  telephone : VARCHAR
    * date_inscription : DATE
}

entity Vehicule {
    * id_vehicule : INT
    --
    * immatriculation : VARCHAR
    * marque : VARCHAR
    * modele : VARCHAR
    * couleur : VARCHAR
    * nb_places : INT
}

entity Ville {
    * id_ville : INT
    --
    * nom : VARCHAR
    * province : VARCHAR
}

entity Trajet {
    * id_trajet : INT
    --
    * date_heure_depart : DATETIME
    * places_offertes : INT
    * prix_par_place : DECIMAL
    * statut : VARCHAR
}

entity Reservation {
    * id_reservation : INT
    --
    * date_reservation : DATETIME
    * nb_places : INT
    * statut : VARCHAR
}

entity Paiement {
    * id_paiement : INT
    --
    * montant : DECIMAL
    * date_paiement : DATETIME
    * mode_paiement : VARCHAR
}

entity Evaluation {
    * id_evaluation : INT
    --
    * note : INT
    * commentaire : VARCHAR
    * date_evaluation : DATE
}

entity Preference {
    * id_preference : INT
    --
    * libelle : VARCHAR
}

Utilisateur "1" -- "0..*" Vehicule : possède >
Utilisateur "1" -- "0..*" Trajet : offre >
Trajet "0..*" -- "1" Vehicule : utilise >
Trajet "0..*" -- "1" Ville : part de >
Trajet "0..*" -- "1" Ville : arrive à >
Utilisateur "1" -- "0..*" Reservation : fait >
Trajet "1" -- "0..*" Reservation : reçoit >
Reservation "1" -- "0..1" Paiement : est réglée par >
Utilisateur "1" -- "0..*" Evaluation : écrit >
Evaluation "0..*" -- "1" Utilisateur : vise >
Evaluation "0..*" -- "1" Trajet : concerne >
Trajet "0..*" -- "0..*" Preference : a >
@enduml

### covoiturage_logique.png

![covoiturage_logique.png](doc/covoiturage_logique.png)

## Modele physique

@startuml covoiturage_physique
!define TABLE(name,desc) class name as "desc" << (T,#FFAAAA) >>
!define PK(x) <u>x</u>
!define FK(x) <i>x</i>
skinparam classIconStyle false
hide empty methods
hide empty fields

TABLE(utilisateur, "utilisateur") {
    *PK(id_utilisateur) : INT
    --
    *nom : VARCHAR(50)
    *prenom : VARCHAR(50)
    *courriel : VARCHAR(100)
    telephone : VARCHAR(20)
    *date_inscription : DATE
}

TABLE(vehicule, "vehicule") {
    *PK(id_vehicule) : INT
    --
    *FK(id_proprietaire) : INT
    *immatriculation : VARCHAR(10)
    *marque : VARCHAR(30)
    *modele : VARCHAR(30)
    couleur : VARCHAR(20)
    *nb_places : INT
}

TABLE(ville, "ville") {
    *PK(id_ville) : INT
    --
    *nom : VARCHAR(50)
    *province : VARCHAR(30)
}

TABLE(trajet, "trajet") {
    *PK(id_trajet) : INT
    --
    *FK(id_conducteur) : INT
    *FK(id_vehicule) : INT
    *FK(id_ville_depart) : INT
    *FK(id_ville_arrivee) : INT
    *date_heure_depart : TIMESTAMP
    *places_offertes : INT
    *prix_par_place : DECIMAL(6,2)
    *statut : VARCHAR(20)
}

TABLE(reservation, "reservation") {
    *PK(id_reservation) : INT
    --
    *FK(id_passager) : INT
    *FK(id_trajet) : INT
    *date_reservation : TIMESTAMP
    *nb_places : INT
    *statut : VARCHAR(20)
}

TABLE(paiement, "paiement") {
    *PK(id_paiement) : INT
    --
    *FK(id_reservation) : INT
    *montant : DECIMAL(8,2)
    *date_paiement : TIMESTAMP
    *mode_paiement : VARCHAR(20)
}

TABLE(evaluation, "evaluation") {
    *PK(id_evaluation) : INT
    --
    *FK(id_auteur) : INT
    *FK(id_cible) : INT
    *FK(id_trajet) : INT
    *note : INT
    commentaire : VARCHAR(500)
    *date_evaluation : DATE
}

TABLE(preference, "preference") {
    *PK(id_preference) : INT
    --
    *libelle : VARCHAR(50)
}

TABLE(trajet_preference, "trajet_preference") {
    *PK(FK(id_trajet)) : INT
    *PK(FK(id_preference)) : INT
}

utilisateur "1" -- "0..*" vehicule : id_proprietaire >
utilisateur "1" -- "0..*" trajet : id_conducteur >
vehicule "1" -- "0..*" trajet : id_vehicule >
ville "1" -- "0..*" trajet : id_ville_depart >
ville "1" -- "0..*" trajet : id_ville_arrivee >
utilisateur "1" -- "0..*" reservation : id_passager >
trajet "1" -- "0..*" reservation : id_trajet >
reservation "1" -- "0..1" paiement : id_reservation >
utilisateur "1" -- "0..*" evaluation : id_auteur >
utilisateur "1" -- "0..*" evaluation : id_cible >
trajet "1" -- "0..*" evaluation : id_trajet >
trajet "1" -- "0..*" trajet_preference : id_trajet >
preference "1" -- "0..*" trajet_preference : id_preference >
@enduml

### covoiturage_physique.png

![covoiturage_physique.png](doc/covoiturage_physique.png)


## Guide d'installation et d'utilisation

- Installer PostgreSQL
- Creer son compte en prenant le soin de noter le mots de passe quelque part
- Connecter sa base de donne postgreSQL avec ton ide, de preference pycharm ou datagrip
- connecter sa base de donneer son ide
- executer le fichier covoiturage_create.sql
- executer le fichier de donnee covoiturage_insert.sql
- executer covoiturage_select.sql pour voir les requettes


## Exemples de requêtes commentées

### Requete 1
select u.prenom, u.nom, r.id_reservation
from utilisateur u
         left outer join reservation r on u.id_utilisateur = r.id_passager;
### Explication
Affiche tous les utilisateurs avec leurs réservations. Avec un left outer join, les
utilisateurs qui n'ont jamais réservé sont gardés : leur colonne id_reservation sont vide.

### Requete 2
select id_trajet, prix_par_place
from trajet
where prix_par_place > (select avg(prix_par_place) from trajet);
### Explication
Affiche les trajets plus chers que le prix moyen. La sous-requête entre parenthèses est calculée en premier lieu: elle donne le
prix moyen de tous les trajets. La requête principale garde ensuite les trajets dont le prix est plus
élevé que la moyenne calcule

### Requete 3
select u.prenom, u.nom, e.note
from utilisateur u
         inner join evaluation e on u.id_utilisateur = e.id_cible
where e.note > (select avg(note) from evaluation)
order by u.nom;
### Explication
Affiche les utilisateurs qui ont reçu une note plus haute que la note moyenne. le inner join relie chaque évaluation à l'utilisateur
la sous-requête calcule la note moyenne de toutes les évaluations, le where garde seulement les évaluations dont la note dépasse la moyenne calculee
le order by trie le résultat par nom.

## Ressources

- license : https://opensource.org/license/mit
- donne du covoiturage_insert: ia