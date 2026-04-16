create database wallet;
use wallet;

create table users (
	usersId int primary key,
    usersName varchar(50) not null,
    usersEmail varchar(100) unique not null,
    age int check (age > 0) not null
);

create table wallet(
	walletId int primary key,
    balance decimal(10,2) check(blance >= 0) not null,
    usersId int,
    foreign key(usersId) references users (usersId)
);

create table transactions(
	transactionsId int primary key,
    walletId int not null,
    transactionsType varchar(10) not null check(transactionsType in ('DEPOSIT', 'WITHDRAW', 'PAYMENT')),
    transactionsAmount decimal(15,2) not null,
    transactionsStatus varchar(10) not null check(transactionsStatus in ('PENDING', 'SUCCESS', 'FAILED')),
    transactionsCreatedAt datetime not null default(current_timestamp()),
    foreign key(walletId) references wallet (walletId)
);