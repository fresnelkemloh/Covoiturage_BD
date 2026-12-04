# Base de donnee pour le covoiturage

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

## Modele physique