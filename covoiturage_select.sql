-- 2440103 Fresnel foguimgang kemloh
-- Base de données : covoiturage

set search_path to covoiturage;

-- Requête 1: tri et filtrage
-- Affiche les trajets qui coûtent moins de 20$ par place, du moins cher au plus cher.
select id_trajet, date_heure_depart, prix_par_place
from trajet
where prix_par_place < 20
order by prix_par_place;

-- Requête 2: jointure interne
-- Affiche chaque véhicule(marque et modele) avec le nom et premom de son propriétaire.
select u.prenom, u.nom, v.marque, v.modele
from vehicule v
         inner join utilisateur u on v.id_proprietaire = u.id_utilisateur;

-- Requête 3: jointure externe
-- Affiche tous les utilisateurs avec leurs réservations.
select u.prenom, u.nom, r.id_reservation
from utilisateur u
         left outer join reservation r on u.id_utilisateur = r.id_passager;

-- Requête 4: jointure externe droite
-- Affiche les villes d'où aucun trajet ne part.
select v.nom
from trajet t
         right outer join ville v on t.id_ville_depart = v.id_ville
where t.id_trajet is null;

-- Requête 5: agrégation (GROUP BY)
-- Affiche le nombre de réservations pour chaque statut.
select statut, count(*) as n_reservations
from reservation
group by statut;

-- Requête 6: agrégation avec condition
-- Affiche les trajets qui ont au moins 2 réservations.
select id_trajet, count(*) as n_reservations
from reservation
group by id_trajet
having count(*) >= 2;

-- Requête 7: sous-requête
-- Affiche les trajets plus chers que le prix moyen.
select id_trajet, prix_par_place
from trajet
where prix_par_place > (select avg(prix_par_place) from trajet);

-- Requête 8: sous-requête
-- Les utilisateurs qui n'ont jamais offert de trajet.
select prenom, nom
from utilisateur
where id_utilisateur not in (select id_conducteur from trajet);

-- Requête 9: classement
-- Affiche les trajets classés du plus cher au moins cher.
select id_trajet, prix_par_place,
       rank() over (order by prix_par_place desc) as rang
from trajet
order by rang;

-- Requête 10: fonction de fenêtrage
-- Affiche les réservations de chaque trajet, numérotées dans l'ordre où elles
-- ont été faites. La numérotation recommence à 1 pour chaque trajet.
select id_trajet, id_reservation, date_reservation,
       row_number() over (partition by id_trajet order by date_reservation) as no_reservation
from reservation;

-- Requête 11:
-- Affiche les passagers qui ont au moins 3 places dans des réservations confirmées.
select u.prenom, u.nom, sum(r.nb_places) as n_places
from utilisateur u
         inner join reservation r on u.id_utilisateur = r.id_passager
where r.statut = 'confirmee'
group by u.id_utilisateur, u.prenom, u.nom
having sum(r.nb_places) >= 3
order by n_places desc;

-- Requête 12:
-- Classement des passagers selon leur nombre de réservations.
select u.prenom, u.nom, count(r.id_reservation) as n_reservations,
       rank() over (order by count(r.id_reservation) desc) as rang
from utilisateur u
         inner join reservation r on u.id_utilisateur = r.id_passager
group by u.id_utilisateur, u.prenom, u.nom
order by rang;

-- Requête 13:
-- Affiche les utilisateurs qui ont reçu une note plus haute que la note moyenne.
select u.prenom, u.nom, e.note
from utilisateur u
         inner join evaluation e on u.id_utilisateur = e.id_cible
where e.note > (select avg(note) from evaluation)
order by u.nom;
