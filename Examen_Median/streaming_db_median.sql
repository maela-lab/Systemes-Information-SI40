/*CREATE table artiste(
id SERIAL PRIMARY KEY,
nom varchar,
pays varchar,
date_debut date
);*/

--INSERT INTO artiste(id,nom,pays,date_debut)VALUES(1,'Daft Punk','France','1993-01-01');
--INSERT INTO artiste(id,nom,pays,date_debut)VALUES(2,'The Weekend','Canada','2010-01-01');

/*CREATE table album(
id SERIAL PRIMARY KEY,
titre text,
date_sortie date,
id_artiste  INT   REFERENCES artiste(id)
);*/

--INSERT INTO album(id,titre,date_sortie)VALUES(1,'Discovery','2001-03-12',1);
--INSERT INTO album(id,titre,date_sortie,id_artiste)VALUES(2,'Random Access Memories','2013-05-17',1);
--INSERT INTO album(id,titre,date_sortie,id_artiste)VALUES(3,'After Hours','2020-03-20',2);

/*CREATE table piste(
id SERIAL PRIMARY KEY,
titre text,
duree_seconde int ,
genre varchar,
id_album INT   REFERENCES album(id)
);*/

--INSERT INTO piste(id,titre,duree_seconde,genre,id_album)VALUES(1,'One More Time',320,'Electro',1);
--INSERT INTO piste(id,titre,duree_seconde,genre,id_album)VALUES(2,'Aerodynamic',207,'French Touch',1);
--INSERT INTO piste(id,titre,duree_seconde,genre,id_album)VALUES(3,'Blinding lights',200,'Synthwave',3);
--INSERT INTO piste(id,titre,duree_seconde,genre,id_album)VALUES(4,'Save your tears',215,'Pop',3);

/*CREATE table utilisateur(
id SERIAL PRIMARY KEY,
pseudo varchar,
email varchar ,
premium varchar

);*/

/*INSERT INTO utilisateur(id,pseudo,email,premium)VALUES
(1,'Alice_vIP','alice@mail.com',TRUE),
(2,'Bob_Free' ,'bob@mail.com',FALSE);*/

/*CREATE table playlist(
id SERIAL PRIMARY KEY,
nom_playlist varchar,
id_utilisateur INT   REFERENCES utilisateur(id)

);*/

--INSERT INTO playlist(id,nom_playlist , id_utilisateur )VALUES
--(1,'Top_Hits',1),
--(2,'Chill Mode',2);

/*CREATE table contenu_playlist(

primary key(id_playlist, id_piste),
date_ajout date,
id_playlist INT   REFERENCES playlist(id),
id_piste INT   REFERENCES piste(id)

);*/

--INSERT INTO contenu_playlist(id_playlist,id_piste, date_ajout )VALUES
--(1,1,'2024-01-10'),
--(1,3,'2024-01-12'),
--(2,4,'2024-02-01');

--SELECT p.titre
--from piste p
--join album a on p.id = a.id_artiste;

--SELECT a.nom , COUNT(al.id_artiste)
--FROM artiste a
--left join  album al on a.id = al.id_artiste
--GROUP BY  a.nom; 

--select p.nom_playlist 
--From  playlist p
--join contenu_playlist c on p.id = c.id_playlist
---join piste pi on pi.id = c.id_piste
--WHERE  pi.duree_seconde > 180;

--CREATE Function get_duree_totale_artiste(id_art INT)
--RETURN INT AS $$
--BEGIN 
--SELECT  SUM(duree_seconde) into duree_total
--FROM piste
--END $$ language plgsql; 

--CREATE TRIGGER tg_verif_premium
--BEFORE INSERT ON contenu_playlist
--for each row 
--EXECUTE  FUNCTION ajout_playlist();

--create function ajout_playlist() return trigger  as $$

--create table historique_ecoute(
--id serial primary key,
--id_utilisateur int references utilisateur(id),
--id_piste int  references piste(id),
--date_lecture date

---);



