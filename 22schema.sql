CREATE DATABASE  IF NOT EXISTS RAILWAY_REGISTRATION_FINAL;
USE RAILWAY_REGISTRATION_FINAL;
SET foreign_key_checks = 0;

DROP TABLE IF EXISTS `Customer`;
create table Customer (
firstName varchar(50) default null,
lastName varchar(50) default null,
telephone varchar(15) default null,
address varchar(100) default null,
city varchar(50) default null,
state varchar(50) default null,
zipcode int default null,
email varchar(255) default null,
username varchar(50) NOT null,
password varchar(50) NOT null,
primary key(username)
);
LOCK TABLES `Customer` WRITE;
  INSERT INTO `Customer` VALUES ('Jhonny','doe','1234567890','bubble st','Edison','NJ','08817','jhonnydoe@gmail.com','user5','pass5');
UNLOCK TABLES;

DROP TABLE IF EXISTS `Station`;
create table Station(
  stationId int NOT NULL,
  stationName varchar(50) NOT null,
  city varchar(50) default null,
  state varchar(50) default null,
  PRIMARY KEY (stationId)
);

LOCK TABLES `Station` WRITE;
  INSERT INTO `Station` VALUES ('101','East Orange','East Orange','New Jersey'),('102','Edison','Edison','New Jersey'),('103','Elizabeth','Elizabeth','New Jersey'),('104','Fanwood','Fanwood','New Jersey'),('105','Hackettstown','Hackettstown','New Jersey'),('106','Metuchen','Metuchen','New Jersey'),('107','Metropark','Iselin','New Jersey'),('108','Newark','Newark','New Jersey');
UNLOCK TABLES;	


DROP TABLE IF EXISTS `Train`; 
create table Train(
	train_id int NOT null,
    total_number_of_seats int default null,
    total_number_of_cars int default null,
    primary key (train_id) 
);
LOCK TABLES `Train` WRITE;
  INSERT INTO `Train` VALUES ('1001','500','10'),('1002','480','9');
UNLOCK TABLES;


DROP TABLE IF EXISTS `Employee`;
create table Employee (
	firstName varchar(50) default null,
    lastName varchar(50) default null,
    ssn varchar(15) NOT null,
    username varchar(50) default null,
    password varchar(50) default null,
    primary key (ssn)
);
LOCK TABLES `Employee` WRITE;
  INSERT INTO `Employee` VALUES ('john','doe','123-45-6789','empuser','emppass');
UNLOCK TABLES;

DROP TABLE IF EXISTS `Route`;
create table Route(
  routeId int not null,
  stationId_origin int default null,
  stationId_destination int default null,
  total_travel_time int default null,
  number_of_stops int default null,
  dicount decimal(3,2),
  one_way_fare int not null,
  two_way_fare int not null,
  weekly_fare int not null,
  monthly_fare int not null,
  
  PRIMARY KEY (routeId),
  foreign key(stationId_origin) references Station(stationId) ON DELETE CASCADE ON UPDATE CASCADE,
  foreign key(stationId_destination) references Station(stationId) ON DELETE CASCADE ON UPDATE CASCADE
);

LOCK TABLES `Route` WRITE;
  INSERT INTO `Route` VALUES ('10001','101','108','6','4','9.99','5','10','35','150'),('10002','108','101','4','6','9.99','5','10','35','150');
UNLOCK TABLES;

DROP TABLE IF EXISTS `Train_Schedule`;
create table Train_Schedule(
	transit_line_name varchar(50) Not null,
    trainId int Not null,
    routeId int Not null,
    station_arrival_time datetime,
    station_departure_time datetime,
    stationId int,
    available_seats int,
    delay_diff time DEFAULT '00:00:00',
    primary key(trainId,station_arrival_time,stationId),
    foreign key(trainId) references Train(train_id) ON DELETE CASCADE ON UPDATE CASCADE,
    foreign key(routeId) references Route(routeId) ON DELETE CASCADE ON UPDATE CASCADE,
    foreign key(stationId) references Station(stationId) ON DELETE CASCADE ON UPDATE CASCADE
);

LOCK TABLES `Train_Schedule` WRITE;
INSERT into Train_Schedule values ('nj transit' ,'1001','10001', '2020-04-20 01:15','2020-04-20 01:20','101','400','00:00'),('nj transit' ,'1001','10001', '2020-04-20 01:30','2020-04-20 01:45','102','400','00:00'),('nj transit' ,'1001','10001', '2020-04-20 02:00','2020-04-20 02:30','103','400','00:00'),('nj transit' ,'1001','10001', '2020-04-20 03:00','2020-04-20 03:30','104','400','00:00'),('nj transit' ,'1001','10001', '2020-04-20 04:00','2020-04-20 04:30','105','400','00:00'),('nj transit' ,'1001','10001', '2020-04-20 05:00','2020-04-20 05:30','106','400','00:00'),('nj transit' ,'1001','10001', '2020-04-20 06:00','2020-04-20 06:30','107','400','00:00'),('nj transit' ,'1001','10001', '2020-04-20 07:00','2020-04-20 07:30','108','400','00:00'),       ('nj transit2' ,'1002','10002', '2020-04-20 01:15','2020-04-20 01:20','108','400','00:00'),('nj transit2' ,'1002','10002', '2020-04-20 01:30','2020-04-20 01:45','107','400','00:00'),('nj transit2' ,'1002','10002', '2020-04-20 02:00','2020-04-20 02:30','106','400','00:00'),('nj transit2' ,'1002','10002', '2020-04-20 03:00','2020-04-20 03:30','105','400','00:00'),('nj transit2' ,'1002','10002', '2020-04-20 04:00','2020-04-20 04:30','104','400','00:00'),('nj transit2' ,'1002','10002', '2020-04-20 05:00','2020-04-20 05:30','103','400','00:00'),('nj transit2' ,'1002','10002', '2020-04-20 06:00','2020-04-20 06:30','102','400','00:00'),('nj transit2' ,'1002','10002', '2020-04-20 07:00','2020-04-20 07:30','101','400','00:00');
UNLOCK TABLES;

DROP TABLE IF EXISTS `Reservation`;
create table Reservation(
	res_id int not null AUTO_INCREMENT,
    username varchar(50) not null,
    res_date date default null,
    trainId int not null,
    transit_line_name varchar(50) not null,
    origin_datetime datetime not null,
    dest_datetime datetime not null,
    origin_stationId int not null,
    destination_stationID int not null,
    class varchar(20) not null,
    total_fare int not null,
    primary key(res_id),
    foreign key(origin_stationId) references Station(stationId) ON DELETE CASCADE ON UPDATE CASCADE,
    foreign key(destination_stationID) references Station(stationId) ON DELETE CASCADE ON UPDATE CASCADE,
    foreign key(username) references Customer(username) ON DELETE CASCADE ON UPDATE CASCADE,
    foreign key(trainId) references Train(train_id) ON DELETE CASCADE ON UPDATE CASCADE
);

drop table if exists CustomerService;
create table CustomerService(
	unique_id int,
    res_id int,
    username varchar(50),
    employee_ssn varchar(15),
    title varchar(100),
    concerns varchar(500),
    answers varchar(500),
    
    primary key(unique_id),
    foreign key(res_id) references Reservation(res_id) ON DELETE CASCADE ON UPDATE CASCADE,
    foreign key(username) references Customer(username) ON DELETE CASCADE ON UPDATE CASCADE,
    foreign key(employee_ssn) references Employee(ssn) ON DELETE CASCADE ON UPDATE CASCADE
);
LOCK TABLES `CustomerService` WRITE;
  INSERT INTO `CustomerService` VALUES ('1','null','user5','123-456-7890','test','test','test');
UNLOCK TABLES;

DROP TABLE IF EXISTS `Admin`;
create table Admin(
	Username varchar(15),
    Password varchar(20),
    primary key(Password)
);

LOCK TABLES `Admin` WRITE;
  INSERT INTO `Admin` VALUES ('adminuser','adminpass');
UNLOCK TABLES;