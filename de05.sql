create database ESportsManagement;
use ESportsManagement;

create table team (
    team_id int primary key auto_increment,
    team_name varchar(255) not null,
    area varchar(255) not null, 
    team_owner varchar (100) not null,
    year_publish int 
);

create table player(
    player_id int primary key auto_increment,
    player_name varchar(255) not null,
    nickname varchar(255) not null,
    position varchar(20) not null, 
    salary decimal(15, 2),
    team_id int, 
    constraint fk_player_team foreign key (team_id) references team(team_id)
);

create table matchs(
    match_id int primary key auto_increment,
    start_time datetime default current_timestamp,
    result varchar(255) not null
);

create table match_statistic (
    match_id int,
    player_id int,
    kills int default 0,
    deaths int default 0,
    assists int default 0,
    primary key (match_id, player_id),
    constraint fk_player_statistic foreign key (player_id) references player(player_id),
    constraint fk_matchs_statistic foreign key (match_id) references matchs(match_id)
);

-- thêm cột
alter table matchs
add prize int default 0;

 -- đổi tên cột
alter table team change column
nation area varchar(255) not null;

-- xóa bảng
-- drop table match_statistic;
-- drop table matchs;

insert into team
values
(null, 'T1', 'Han Quoc', 'Park Ji Jung', 2000),
(null, 'GAM', 'VIET NAM', 'TI KEY', 2001),
(null, 'GEN', 'Han Quoc', 'PARK HAN SEO', 2002),
(null, 'HLE', 'Han Quoc', 'KIM MING JE', 2003),
(null, 'AL', 'THAI LAN', 'ONANA', 2004);

insert into player
values
(null, 'Tran Quang Thien', 'MesThien', 'JUNG', 2540000, 2),
(null, 'FAKER', 'FAKER', 'MID', 150000000, 1),
(null, 'ONER', 'ONER', 'JUNG', 20000000, 1),
(null, 'KERIA', 'KERIA', 'SP', 140000000, 1),
(null, 'CHOVY', 'CHOVY', 'MID', 16000000, 2);

insert into matchs (match_id, result, player_id, prize)
values
(null, '3-0', 1000),
(null, '3-0', 9900),
(null, '3-0', 5000),
(null, '3-0', 20000),
(null, '3-0', 40000);

insert into match_statistic
values
(1, 1, 12, 6, 7),
(2, 2, 22, 4, 0),
(3, 3, 17, 2, 9),
(4, 4, 8, 9, 2),
(5, 5, 2, 0, 20);


-- Tăng mức lương thêm 20% cho tất cả các tuyển thủ có vị trí thi đấu là 'Jungler' (Đi rừng).

 SET SQL_SAFE_UPDATES = 0;
update player
set salary = salary * 1.2
where postion = 'JUNG';

delete from team
where team_owner is null;

-- tìm tất cả tuyển thủ có mức lương
select * from player
where salary >= 50000000 and salary <= 150000000;

-- Liệt kê danh sách các trận đấu có mã trận là 'MS_007'.
select * from matchs
where match_id = 'MS_007';
-- Tìm danh sách Nickname và Vị trí thi đấu của những tuyển thủ thuộc các đội tuyển có Khu Vuc là 'Vietnam' (VN).
SELECT nickname as 'Biệt danh', postion as 'Vị trí thi đấu'
FROM player as p, team as t
WHERE p.team_id = t.team_id AND t.area = 'VIET NAM';





