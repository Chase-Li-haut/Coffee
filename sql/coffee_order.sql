drop database if exists coffee_order;
create database coffee_order default character set utf8mb4 collate utf8mb4_general_ci;
use coffee_order;

create table t_user (
    id int primary key auto_increment,
    username varchar(50) not null unique,
    password varchar(100) not null,
    role varchar(20) not null,
    real_name varchar(50),
    phone varchar(30),
    created_at datetime not null default current_timestamp
) engine=InnoDB default charset=utf8mb4;

create table t_category (
    id int primary key auto_increment,
    name varchar(50) not null,
    description varchar(255)
) engine=InnoDB default charset=utf8mb4;

create table t_discount_strategy (
    id int primary key auto_increment,
    name varchar(80) not null,
    type varchar(30) not null,
    discount_rate decimal(10,2),
    threshold_amount decimal(10,2),
    reduce_amount decimal(10,2),
    enabled tinyint(1) not null default 1,
    description varchar(255),
    created_at datetime not null default current_timestamp
) engine=InnoDB default charset=utf8mb4;

create table t_coffee (
    id int primary key auto_increment,
    category_id int not null,
    strategy_id int null,
    name varchar(80) not null,
    price decimal(10,2) not null,
    stock int not null default 0,
    image_url varchar(255),
    description varchar(500),
    status tinyint not null default 1,
    created_at datetime not null default current_timestamp,
    constraint fk_coffee_category foreign key (category_id) references t_category(id),
    constraint fk_coffee_strategy foreign key (strategy_id) references t_discount_strategy(id)
) engine=InnoDB default charset=utf8mb4;

create table t_order (
    id int primary key auto_increment,
    user_id int not null,
    order_no varchar(40) not null unique,
    total_amount decimal(10,2) not null,
    discount_amount decimal(10,2) not null,
    pay_amount decimal(10,2) not null,
    status varchar(20) not null default 'PAID',
    created_at datetime not null default current_timestamp,
    constraint fk_order_user foreign key (user_id) references t_user(id)
) engine=InnoDB default charset=utf8mb4;

create table t_order_item (
    id int primary key auto_increment,
    order_id int not null,
    coffee_id int not null,
    coffee_name varchar(80) not null,
    original_price decimal(10,2) not null,
    quantity int not null,
    original_amount decimal(10,2) not null,
    discount_amount decimal(10,2) not null,
    actual_amount decimal(10,2) not null,
    constraint fk_item_order foreign key (order_id) references t_order(id),
    constraint fk_item_coffee foreign key (coffee_id) references t_coffee(id)
) engine=InnoDB default charset=utf8mb4;

insert into t_user(username, password, role, real_name, phone) values
('admin', '123456', 'ADMIN', '系统管理员', '18800000000'),
('user', '123456', 'USER', '普通用户', '18811111111'),
('alice', '123456', 'USER', 'Alice', '18822222222'),
('bob', '123456', 'USER', 'Bob', '18833333333');

insert into t_category(name, description) values
('经典咖啡', '美式、拿铁、摩卡等基础款'),
('特调咖啡', '季节限定与创意风味'),
('冷萃系列', '低温萃取，口感清爽'),
('甜品搭配', '适合搭配咖啡的轻甜点');

insert into t_discount_strategy(name, type, discount_rate, threshold_amount, reduce_amount, enabled, description) values
('新品八折', 'PERCENT', 0.80, null, null, 1, '新品推广，按原价八折'),
('满50减8', 'FULL_REDUCTION', null, 50.00, 8.00, 1, '单品金额满50元减8元'),
('第二杯半价', 'SECOND_HALF', null, null, null, 1, '同一商品每两杯中第二杯半价');

insert into t_coffee(category_id, strategy_id, name, price, stock, image_url, description, status) values
(1, 1, '拿铁', 24.00, 80, '', '浓缩咖啡与牛奶的经典平衡', 1),
(1, null, '美式咖啡', 18.00, 100, '', '干净明亮，适合日常醒神', 1),
(1, 2, '摩卡', 28.00, 60, '', '巧克力香气与咖啡融合', 1),
(2, 1, '焦糖玛奇朵', 30.00, 50, '', '焦糖甜感和奶泡层次明显', 1),
(2, 3, '榛果燕麦拿铁', 32.00, 45, '', '植物基燕麦奶与榛果香气', 1),
(3, null, '经典冷萃', 26.00, 40, '', '低酸度，回甘明显', 1),
(3, 2, '橙香冷萃', 34.00, 35, '', '冷萃咖啡加入橙皮清香', 1),
(4, null, '提拉米苏', 22.00, 30, '', '咖啡风味甜品搭配', 1);

insert into t_order(user_id, order_no, total_amount, discount_amount, pay_amount, status, created_at) values
(3, '202605010001', 48.00, 9.60, 38.40, 'FINISHED', '2026-05-01 10:20:00'),
(3, '202605020001', 60.00, 15.00, 45.00, 'FINISHED', '2026-05-02 14:30:00'),
(4, '202605030001', 52.00, 0.00, 52.00, 'FINISHED', '2026-05-03 11:10:00');

insert into t_order_item(order_id, coffee_id, coffee_name, original_price, quantity, original_amount, discount_amount, actual_amount) values
(1, 1, '拿铁', 24.00, 2, 48.00, 9.60, 38.40),
(2, 4, '焦糖玛奇朵', 30.00, 2, 60.00, 15.00, 45.00),
(3, 2, '美式咖啡', 18.00, 1, 18.00, 0.00, 18.00),
(3, 7, '橙香冷萃', 34.00, 1, 34.00, 0.00, 34.00);
