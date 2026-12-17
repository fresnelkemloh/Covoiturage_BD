-- 2440103 fresnel foguimgang kemloh
set search_path to covoiturage;

insert into utilisateur(nom, prenom, courriel, telephone, date_inscription)
values ('Tremblay', 'Julie', 'julie.tremblay@exemple.com', '514-555-0101', '2025-03-14'),
       ('Gagnon', 'Marc', 'marc.gagnon@exemple.com', '418-555-0102', '2025-06-02'),
       ('Roy', 'Sophie', 'sophie.roy@exemple.com', '819-555-0103', '2025-09-21'),
       ('Côté', 'Alexandre', 'alex.cote@exemple.com', '514-555-0104', '2026-01-10'),
       ('Bouchard', 'Émilie', 'emilie.bouchard@exemple.com', null, '2026-02-18'),
       ('Gauthier', 'Samuel', 'samuel.gauthier@exemple.com', '450-555-0106', '2026-04-05'),
       ('Morin', 'Camille', 'camille.morin@exemple.com', '819-555-0107', '2026-05-30'),
       ('Lavoie', 'Nicolas', 'nicolas.lavoie@exemple.com', '438-555-0108', '2026-11-28');

insert into ville(nom, province)
values ('Montréal', 'Québec'),
       ('Québec', 'Québec'),
       ('Sherbrooke', 'Québec'),
       ('Trois-Rivières', 'Québec'),
       ('Gatineau', 'Québec'),
       ('Ottawa', 'Ontario');

insert into preference(libelle)
values ('Non-fumeur'),
       ('Animaux acceptés'),
       ('Bagages volumineux'),
       ('Musique permise'),
       ('Climatisation');

insert into vehicule(id_proprietaire, immatriculation, marque, modele, couleur, nb_places)
values (1, 'ABC 123', 'Toyota', 'Corolla', 'Bleu', 4),
       (2, 'DEF 456', 'Honda', 'Civic', 'Gris', 4),
       (3, 'GHI 789', 'Hyundai', 'Kona', 'Rouge', 4),
       (7, 'JKL 012', 'Kia', 'Sorento', 'Noir', 6),
       (2, 'MNO 345', 'Ford', 'Escape', null, 4);

insert into trajet(id_conducteur, id_vehicule, id_ville_depart, id_ville_arrivee,
                   date_heure_depart, places_offertes, prix_par_place, statut)
values (1, 1, 1, 2, '2026-11-06 08:00', 3, 25.00, 'termine'),
       (2, 2, 2, 1, '2026-11-08 16:30', 3, 25.00, 'termine'),
       (3, 3, 1, 3, '2026-11-13 17:00', 3, 15.00, 'termine'),
       (7, 4, 1, 5, '2026-11-20 09:00', 5, 22.00, 'termine'),
       (1, 1, 2, 4, '2026-12-05 10:00', 3, 14.00, 'termine'),
       (2, 5, 1, 4, '2026-12-18 18:00', 3, 15.00, 'prevu'),
       (3, 3, 3, 1, '2026-12-20 13:00', 2, 15.00, 'complet'),
       (7, 4, 5, 1, '2026-12-23 08:30', 5, 22.00, 'annule');

insert into trajet_preference(id_trajet, id_preference)
values (1, 1),
       (1, 4),
       (2, 1),
       (2, 5),
       (3, 4),
       (4, 2),
       (4, 3),
       (5, 1),
       (6, 1),
       (7, 5),
       (8, 3);


insert into reservation(id_passager, id_trajet, date_reservation, nb_places, statut)
values (4, 1, '2026-11-01 19:20', 1, 'confirmee'),
       (5, 1, '2026-11-02 12:05', 2, 'confirmee'),
       (3, 2, '2026-11-04 09:45', 1, 'confirmee'),
       (6, 3, '2026-11-10 21:10', 1, 'confirmee'),
       (4, 4, '2026-11-15 08:00', 2, 'confirmee'),
       (5, 4, '2026-11-16 14:30', 1, 'annulee'),
       (6, 5, '2026-12-01 18:00', 1, 'confirmee'),
       (4, 6, '2026-12-10 11:15', 1, 'en_attente'),
       (5, 7, '2026-12-11 16:40', 2, 'confirmee'),
       (6, 8, '2026-12-09 10:00', 1, 'annulee');


insert into paiement(id_reservation, montant, date_paiement, mode_paiement)
values (1, 25.00, '2026-11-01 19:25', 'carte'),
       (2, 50.00, '2026-11-02 12:10', 'interac'),
       (3, 25.00, '2026-11-04 09:50', 'carte'),
       (4, 15.00, '2026-11-10 21:15', 'comptant'),
       (5, 44.00, '2026-11-15 08:05', 'carte'),
       (7, 14.00, '2026-12-01 18:05', 'interac'),
       (9, 30.00, '2026-12-11 16:45', 'carte');


insert into evaluation(id_auteur, id_cible, id_trajet, note, commentaire, date_evaluation)
values (4, 1, 1, 5, 'Conductrice ponctuelle et prudente.', '2026-11-06'),
       (1, 4, 1, 5, 'Passager agréable.', '2026-11-07'),
       (5, 1, 1, 4, 'Bon trajet, un peu de retard au départ.', '2026-11-07'),
       (3, 2, 2, 4, 'Trajet confortable.', '2026-11-09'),
       (6, 3, 3, 3, 'Musique un peu trop forte.', '2026-11-14'),
       (3, 6, 3, 5, 'Très poli et à l''heure.', '2026-11-14'),
       (4, 7, 4, 5, 'Excellent, je recommande.', '2026-11-21'),
       (6, 1, 5, 2, 'Départ avec 30 minutes de retard.', '2026-12-06');
