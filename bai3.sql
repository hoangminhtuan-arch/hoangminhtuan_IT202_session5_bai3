create database bai3_ss5;

use bai3_ss5;

create table Drivers(
	driver_ID int not null primary key,
    full_Name varchar(100) not null,
    status tinyint not null comment '0: BUSY, 1: AVAILABLE, 2: INACTIVE ',
    trust_score int not null check(trust_score between 0 and 100),
    distance_km decimal(5,2) not null check (distance_km >= 0)
);

INSERT INTO Drivers (driver_ID, full_Name, status, trust_score, distance_km) VALUES
(1, 'Nguyen Van A', 1, 90, 2.20),
(2, 'Tran Thi B', 0, 75, 5.20),
(3, 'Le Van C', 1, 88, 1.75),
(4, 'Pham Thi D', 2, 60, 0.00),
(5, 'Hoang Van E', 1, 95, 3.10),
(6, 'Do Thi F', 0, 70, 4.00),
(7, 'Nguyen Van G', 1, 85, 2.20),
(8, 'Tran Van H', 2, 50, 0.00),
(9, 'Le Thi I', 1, 92, 6.30),
(10, 'Pham Van K', 0, 80, 7.00);

select * from Drivers
where status = 1 and trust_score >= 80
order by distance_km asc , trust_score desc;