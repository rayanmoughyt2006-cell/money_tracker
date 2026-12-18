<-----------CREAT FIRST DATABASE ------->
CREATE DATABASE money_tracker;

USE money_tracker;

<------CREATE catregories TABL------>
CREATE TABLE categories(
    ID INT AUTO_INCREMENT PRIMARY KEY,
    NAME NOT NULL UNIQUE,
    DESCRIPTION ,
);

    <-----  // creat transction table-- --> 

 CREATE TABLE transactions(  
    ID INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
       AMOUNT DECIMAL(10, 2) NOT NULL CHECK (AMOUNT > 0),
         DESCRIPTION TEXT NOT NULL, TYPE ENUM('income', 'expense') NOT NULL,
          DATEDETRANSFER DATE  NOT NULL,
            CATEGORY_ID INT ,
              CONSTRAINT transaction_to_categories FOREIGN KEY (CATEGORY_ID) REFERENCES categories(id) 
              );



<----- inert le  6 catégories  dans la table de categories---->
INSERT INT categories (name , desctiption, TYPE);
VALUES ('Alimentation', ' Courses, restaurant et cafes');


<-----------------USE SELECT * FROM categoreis for check the result -------------------------->

SELECT * FROM categories;

<------------------- modifier une transaction existante.------------------------------->

 UPDATE transactions SET  AMOUNT  = '100' WHERE ID = 1;

 <---------------------------------- supprimer une transaction existante.---------------------------------->

 DELETE FROM transaction WHERE id = 1;

 <---------------------------------afficher toutes les transactions enregistrées----------------------------------->
 SELECT * FROM transaction;

 <----------------------------------------------afficher uniquement les revenus.-------------------------------------->

 select * from transactions WHERE TYPE = 'income';
 select AMOUNT  from transactions WHERE TYPE = 'income';

 <-------------------------------------fficher uniquement les dépenses.--------------------------------->

 select AMOUNT  from transactions WHERE TYPE = 'expense';

 <----------------------------------------rechercher les transactions dont le montant dépasse 500 DH.--------------------------------------->

 select  select * from transactions WHERE AMOUNT >= 500;

 <-----------------------------------------------------afficher les transactions effectuées entre deux dates.----------------------------------->

 select * from transactions where DATEDETRANSFER  BETWEEN '2025-09-05' AND '2025-9-10';

 <--------------------------------rechercher les transactions appartenant à une catégorie précise.------------------------>

  SELECT *  FROM categories JOIN transactions AS t2 ON (t2.CATEGORY_ID = 1) = categories.id;

  <-------------------------------rechercher les transactions dont la description contient un mot précis.-------------------------------->

   select * from transactions WHERE DESCRIPTION = 'Loyer de septembre'
    select * from transactions WHERE DESCRIPTION LIKE '%Loyer%';

    <---------------------------------------afficher les transactions triées par date ou par montant.--------------------------->

     select * from transactions  ORDER BY AMOUNT   ASC,

     <-------------------------------------------5 transactions ayant les montants les plus élevés.-------------------------------------------->

      select * FROM transactions ORDER BY AMOUNT DESC LIMIT 5;

      <----------------------------------------fficher les 10 dernières transactions enregistrées.------------------------------------>

       SELECT * FROM transactions order by DATEDETRANSFER DESC LIMIT 10;

       <--------------------------- calculer le total des revenus.----------------------------------------->

       select sum(AMOUNT) from transactions WHERE TYPE = 'income';

       <-----------------------------------------------calculer le total des dépenses.-------------------------------->

       select sum(AMOUNT) from transactions WHERE TYPE = 'expanse';

<---------------------------------- calculer le solde actuel (revenus - dépenses)---------------->

 select (SELECT SUM(AMOUNT) FROM transactions WHERE TYPE = 'income') - (SELECT SUM(AMOUNT) FROM transactions WHERE TYPE = 'expense') AS total

 <---------------------------------calculer le nombre total de transaction------------------------------->

  select count(*) from transactions;

<------------------------------------------- calculer le montant moyen des dépenses.-------------------------------------->

 SELECT (SELECT SUM(AMOUNT) FROM transactions WHERE TYPE = 'expense') / (select count(AMOUNT) FROM transactions  WHERE TYPE = 'expense') AS TOTAL;

 <---------------------------------------------s identifier la dépense la plus élevée.------------------------------------------------->
 
 select (select max(AMOUNT) from transactions WHERE TYPE = 'expense')as MAX;

 <------------------------------------ identifier la dépense la moins élevée.----------------------------------------------------->

  select (select min(AMOUNT) from transactions WHERE TYPE = 'expense')as MIN;

  <------------------------------------------------------------------------->calculer le montant total des dépenses effectuées pendant un mois précis.

   select AMOUNT from transactions where DATEDETRANSFER LIKE '%2026-05%' AND TYPE = 'expense;

   <--------------------------------------calculer le montant total des revenus effectués pendant un mois précis.-------------------------------------------------->
   
   select Sum(AMOUNT) from transactions where DATEDETRANSFER LIKE '%2026-09%' AND TYPE = 'income';
   