CREATE TABLE IF NOT EXISTS Salesman(
  Salesman_id TEXT PRIMARY KEY,
  name TEXT,
  city TEXT,
  comission TEXT
);

INSERT INTO Salesman(Salesman_id,name,city,comission) VALUES
  ('1001','Aditya','Dhaka','0.15'),
  ('1002','Tanny','Chittagong','0.12'),
  ('1003','Adrija','Delhi','0.14'),
  ('1005','Bidan','New York','0.13'),
  ('1007','Hensy','Paris','0.16'),
  ('1008','Nick','California','0.11');

CREATE TABLE IF NOT EXISTS Customer(
  cust_id TEXT,
  cust_name TEXT PRIMARY KEY,
  city TEXT,
  grade TEXT,
  Salesman_id TEXT
);

INSERT INTO Customer(cust_id,cust_name,city,grade,Salesman_id) VALUES
  ('3001','Brad Johnson','New York','300','1001'),
  ('3002','Nick Digiovanni','California','100','1002'),
  ('3003','Arati Bala','Feni','200','1003'),
  ('3004','Gungi Biochalles','Rome','150','1009'),
  ('3005','Kengi Kai','Gujarat','400','1005'),
  ('3006','Gojo Michaels','New Jersey',NULL,'1006'),
  ('3007','Sheikh Abdullah','Dubai',NULL,'1007'),
  ('3008','JJ Fimenns','London',NULL,'1008');

CREATE TABLE IF NOT EXISTS Orders(
  ord_no TEXT PRIMARY KEY,
  purch_amt TEXT,
  ord_date TEXT,
  cust_id TEXT,
  Salesman_id TEXT
);

INSERT INTO Orders(ord_no,purch_amt,ord_date,cust_id,Salesman_id) VALUES
  ('70001','120.0','12-12-25','3005','1001'),
  ('70002','140.5','23-07-25','3003','1007'),
  ('70003','172.3','13-09-25','3007','1002'),
  ('70004','160.2','19-12-25','3008','1005'),
  ('70005','167.0','30-12-25','3001','1003'),
  ('70006','138.9','03-01-26','3004','1004'),
  ('70007','156.7','22-12-25','3002','1006');

SELECT Customer.cust_name,Salesman.name,Salesman.city
FROM Customer
JOIN Salesman on Customer.city=Salesman.city;

SELECT Customer.cust_name,Salesman.name
FROM Customer
JOIN Salesman on Customer.Salesman_id=Salesman.Salesman_id;


CREATE TABLE IF NOT EXISTS nomnom(
  NAME TEXT,
  NEIGHBOURHOOD TEXT,
  CUISINE TEXT,
  REVIEW REAL,
  PRICE TEXT,
  HEALTH TEXT
);

INSERT INTO nomnom(NAME,NEIGHBOURHOOD,CUISINE,REVIEW,PRICE,HEALTH) VALUES
  ('Peter','Brooklyn','Steak',4.4,'$$$$','A'),
  ('Jongro','Midtown','Korean',3.5,'$$','A'),
  ('Pocha','Midtown','Pizza',4,'$$$','B'),
  ('Lighthouse','Queens','Chinese',3.9,'$','A'),
  ('Minca','Downtown','American',4.6,'$$$',''),
  ('Marea','Chinatown','Chinese',3.0,'$$',''),
  ('Dirty Candy','Uptown','Italian',4.9,'$$$$','B'),
  ('Di Fara Pizza','Brooklyn','Pizza',3.8,'$$$','A');


SELECT * FROM nomnom;


SELECT DISTINCT NEIGHBOURHOOD FROM nomnom;


SELECT DISTINCT CUISINE FROM nomnom;


SELECT * FROM nomnom WHERE CUISINE = 'Chinese';


SELECT * FROM nomnom WHERE REVIEW >=4;


SELECT * FROM nomnom WHERE CUISINE = 'Italian' AND PRICE = '$$$';


SELECT * FROM nomnom WHERE NAME LIKE '%Candy%';


SELECT * FROM nomnom 
WHERE NEIGHBOURHOOD IN ( 'Midtown' , 'Downtown','Chinatown');

SELECT * FROM nomnom ORDER BY REVIEW DESC LIMIT 4;







