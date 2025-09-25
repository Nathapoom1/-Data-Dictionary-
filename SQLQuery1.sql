CREATE DATABASE ZooDB;

CREATE TABLE AnimalType (
    animal_type_id INT PRIMARY KEY not null,
    type_name NVARCHAR(100) NOT NULL,
    description NVARCHAR(MAX) NULL
);
CREATE TABLE SpeciesInfo (
    species_info_id INT PRIMARY KEY not null,
    common_name NVARCHAR(100) NOT NULL,
    scientific_name NVARCHAR(100) NULL,
    habitat NVARCHAR(MAX) NULL,
    diet NVARCHAR(MAX) NULL,
    conservation_status NVARCHAR(100) NULL,
    description NVARCHAR(MAX) NULL
);
create table Enclosure (
    enclosure_id int primary key not null,
    name nvarchar(100) not null,
    location nvarchar (200) null
);
create table Keeper (
    keeper_id int primary key not null,
    name nvarchar(100) not null,
    phone nvarchar(100) null,
    email nvarchar(100) null,
);
create table EnclosureKeeper (
    enclosure_id int  not null,
    keeper_id int  not null,
    primary key (enclosure_id,keeper_id),
    foreign key(enclosure_id) references Enclosure(enclosure_id),
    foreign key(keeper_id) references keeper(keeper_id)
);
create table Food(
    food_id int primary key not null,
    name nvarchar(100) not null,
    type nvarchar(100),
    unit nvarchar(50),
);
create table Animal(
    animal_id int primary key not null,
    name nvarchar(100) not null,
    gender nvarchar(10),
    birth_date date,
    enclosure_id int,
    animal_type_id int,
    species_info_id int,
    foreign key(enclosure_id) references enclosure(enclosure_id),
    foreign key(animal_type_id) references animaltype(animal_type_id),
    foreign key(species_info_id) references speciesinfo(species_info_id),
);
create table FeedingSchedule(
    feeding_id int primary key not null,
    animal_id int not null,
    food_id int not null,
    amount decimal(10,2),
    feeding_date date,
    feeding_time time,
    keeper_id int,
    foreign key(animal_id) references animal(animal_id),
    foreign key(food_id) references food(food_id),
    foreign key(keeper_id) references keeper(keeper_id),
);