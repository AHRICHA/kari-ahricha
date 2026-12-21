

-- USE KARI;


-- CLIENT 1 :

-- INSERT INTO CLIENT(NOM, PRENOM, PHONE, EMAIL, VILLE, DATE_PERMIS)
-- VALUES ("EL AMRANI", "KARIM", "0612345601", "karim.elamrani@exemple.ma", "NADOR", "2015-06-12");


-- INSERT INTO CLIENT(NOM, PRENOM, PHONE, EMAIL, VILLE, DATE_PERMIS)
-- VALUES
-- ("BENALI", "SARA", "0623456702", "sara.benali@exemple.ma", "NADOR", "04-03-2019"),
-- ("OUAZZANI", "MEHDI", "0634567803", "mehdi.ouazzani@exemple.ma", "SELOUANE", "20-11-2012"),
-- ("HADDOUU", "NADIA", "0645678904", "nadia.haddou@exemple.ma", "NADOR", "15-09-2020"),
-- ("MARTIN", "julien", "0656789005", "julien.martin@exemple.fr", "LYON", "08-01-2010"),
-- ("AIT BRAHIM", "YOUSSRA", "0667890106", "youssra.aitbrahim@exemple.ma", "ZAIO", "30-07-2018"),
-- ("TAHIRI", "OMAR", "0678901207", "omar.tahiri@exemple.ma", "NADOR", "22-05-2016"),
-- ("RAHMOUNI", "IMANE", "0689012308", "imane.rahmouni@exemple.ma", "AL HOCEIMA", "11-02-2021"),
-- ("GARCIA", "LUCIA", "0690123409", "lucia.garcia@exemple.es", "MALAGA", "03-10-2014"),
-- ("BOUZID", "ANAS", "0601234510", "anas.bouzid@exemple.ma", "NADOR", "01-12-2022");



USE KARI;


--CLIENT 1 :

INSERT INTO CLIENT(NOM, PRENOM, PHONE, EMAIL, VILLE, DATE_PERMIS)
VALUES ("EL AMRANI", "KARIM", "0612345601", "karim.elamrani@exemple.ma", "NADOR", "2015-06-12");


INSERT INTO CLIENT(NOM, PRENOM, PHONE, EMAIL, VILLE, DATE_PERMIS)
VALUES
("BENALI", "SARA", "0623456702", "sara.benali@exemple.ma", "NADOR", "2019-03-04"),
("OUAZZANI", "MEHDI", "0634567803", "mehdi.ouazzani@exemple.ma", "SELOUANE", "2012-11-20"),
("HADDOUU", "NADIA", "0645678904", "nadia.haddou@exemple.ma", "NADOR", "2020-09-15"),
("MARTIN", "julien", "0656789005", "julien.martin@exemple.fr", "LYON", "2010-01-08"),
("AIT BRAHIM", "YOUSSRA", "0667890106", "youssra.aitbrahim@exemple.ma", "ZAIO", "2018-07-30"),
("TAHIRI", "OMAR", "0678901207", "omar.tahiri@exemple.ma", "NADOR", "2016-05-22"),
("RAHMOUNI", "IMANE", "0689012308", "imane.rahmouni@exemple.ma", "AL HOCEIMA", "2021-02-11"),
("GARCIA", "LUCIA", "0690123409", "lucia.garcia@exemple.es", "MALAGA", "2014-10-03"),
("BOUZID", "ANAS", "0601234510", "anas.bouzid@exemple.ma", "NADOR", "2022-12-01");



--VEHICULES

INSERT INTO VEHICULE(IMMATRICULATION, MARQUE, MODELE, ANNE, CARBURANT, COULEUR, PRIX_JOUR_CENTIMES, KILOMETRAGE)
VALUES
("48213-A-6", "DACIA", "LOGAN", 2021, "DIESEL", "blanc", 25000, 45200),
("51877-B-6", "RENAULT", "CLIO 5", 2022, "essence", "GRIS", 30000, 32800),
("60342-A-6", "PEUGEOT", "208", 2023, "ESSENCE", "ROUGE", 35000, 18900),
("37129-D-6", "HYUNDAI", "accent", 2020, "DIESEL", "NOIR", 28000, 78400),
("55901-B-6", "DACIA", "DUSTER", 2022, "DIESEL", "BLUE", 45000, 40150),
("62458-A-6", "TOYOTA", "COROLLA HYB", 2024, "HYBRIDE", "BLANC",60000, 9600);