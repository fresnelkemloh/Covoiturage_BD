-- 2440103 Fresnel foguimgang kemloh
drop schema if exists covoiturage cascade;
create schema covoiturage;
set search_path to covoiturage;

create table utilisateur
(
    id_utilisateur   integer generated always as identity primary key,
    nom              varchar(50) not null,
    prenom           varchar(50) not null,
    courriel         varchar(50) not null unique,
    telephone        varchar(12),
    date_inscription date        not null
);

create table ville
(
    id_ville integer generated always as identity primary key,
    nom      varchar(50) not null,
    province varchar(50) not null,
    unique (nom, province)
);

create table preference
(
    id_preference integer generated always as identity primary key,
    libelle       varchar(25) not null unique
);

create table vehicule
(
    id_vehicule     integer generated always as identity primary key,
    id_proprietaire integer references utilisateur (id_utilisateur) not null,
    immatriculation varchar(10)                                     not null unique,
    marque          varchar(30)                                     not null,
    modele          varchar(30)                                     not null,
    couleur         varchar(20),
    nb_places       integer                                         not null check (nb_places > 0 and nb_places <= 9)
);

create table trajet
(
    id_trajet         integer generated always as identity primary key,
    id_conducteur     integer references utilisateur (id_utilisateur) not null,
    id_vehicule       integer references vehicule (id_vehicule)       not null,
    id_ville_depart   integer references ville (id_ville)             not null,
    id_ville_arrivee  integer references ville (id_ville)             not null,
    date_heure_depart timestamp                                       not null,
    places_offertes   integer                                         not null check (places_offertes > 0),
    prix_par_place    decimal(6, 2)                                   not null check (prix_par_place >= 0),
    statut            varchar(20)                                     not null
        check (statut in ('prevu', 'complet', 'termine', 'annule')),
    check (id_ville_depart <> id_ville_arrivee)
);

create table reservation
(
    id_reservation   integer generated always as identity primary key,
    id_passager      integer references utilisateur (id_utilisateur) not null,
    id_trajet        integer references trajet (id_trajet)           not null,
    date_reservation timestamp                                       not null,
    nb_places        integer                                         not null check (nb_places > 0),
    statut           varchar(20)                                     not null
        check (statut in ('en_attente', 'confirmee', 'annulee'))
);

create table paiement
(
    id_paiement    integer generated always as identity primary key,
    id_reservation integer references reservation (id_reservation) not null unique,
    montant        decimal(8, 2)                                   not null check (montant >= 0),
    date_paiement  timestamp                                       not null,
    mode_paiement  varchar(20)                                     not null
        check (mode_paiement in ('carte', 'interac', 'comptant'))
);

create table evaluation
(
    id_evaluation   integer generated always as identity primary key,
    id_auteur       integer references utilisateur (id_utilisateur) not null,
    id_cible        integer references utilisateur (id_utilisateur) not null,
    id_trajet       integer references trajet (id_trajet)           not null,
    note            integer                                         not null check (note >= 1 and note <= 5),
    commentaire     varchar(500),
    date_evaluation date                                            not null,
    check (id_auteur <> id_cible),
    unique (id_auteur, id_cible, id_trajet)
);

create table trajet_preference
(
    id_trajet     integer references trajet (id_trajet)         not null,
    id_preference integer references preference (id_preference) not null,
    primary key (id_trajet, id_preference)
);
