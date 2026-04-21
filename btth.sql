create database star_rating;
use star_rating;

create table users (
	user_id int auto_increment primary key,
    user_name varchar(255) not null,
    email varchar(255) unique not null,
    created_at timestamp default current_timestamp
);

create table hotels (
    hotel_id int primary key auto_increment,
    hotel_name varchar(255) not null,
    star_rating int check (star_rating between 1 and 5)
);

create table bookings (
    booking_id int primary key auto_increment,
    user_id int not null,
    hotel_id int not null,
    total_price decimal(15, 2) not null,
    status varchar(50) not null,
    booking_date timestamp default current_timestamp,
    foreign key (user_id) references users(user_id),
    foreign key (hotel_id) references hotels(hotel_id)
);

insert into users (user_name, email) values
('Nguyen Van A', 'a@gmail.com'),
('Tran Thi B', 'b@gmail.com'),
('Le Van C', 'c@gmail.com'),
('Pham Thi D', 'd@gmail.com'),
('Hoang Van E', 'e@gmail.com');

insert into hotels (hotel_name, star_rating) values
('Sunshine Hotel', 5),
('Ocean View Resort', 4),
('Mountain Lodge', 3),
('City Budget Inn', 2),
('Backpacker Hostel', 1);

insert into bookings (user_id, hotel_id, total_price, status) values
(1, 1, 2500000, 'COMPLETED'),
(2, 2, 1800000, 'PENDING'),
(3, 3, 900000, 'CANCELLED'),
(1, 2, 2000000, 'COMPLETED'),
(4, 5, 300000, 'COMPLETED'),
(5, 4, 700000, 'PENDING'),
(2, 1, 2600000, 'COMPLETED'),
(3, 2, 1500000, 'FAILED');

select u.user_name, h.hotel_name, h.star_rating, sum(b.total_price) total
from users u
join bookings b on b.user_id = u.user_id
join hotels h on h.hotel_id = b.hotel_id
where b.status = 'COMPLETED' and b.total_price > 0
group by u.user_id, u.user_name, h.star_rating
having sum(b.total_price) > 50000000
order by h.star_rating desc,
		 total_spent desc;
