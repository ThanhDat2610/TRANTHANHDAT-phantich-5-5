create table Pharmacy_Inventory(
Iventory_Id int auto_increment primary key,
Drug_Name varchar(255),
Batch_Number varchar(50),
DateOfExpire date,
amount int
);

create index idx_drug_name on Pharmacy_Inventory(Drug_Name);
create index idx_expire on Pharmacy_Inventory(DateOfExpire);

create index idx_drug_expire on Pharmacy_Inventory(Drug_Name, DateOfExpire);

explain
select *
from Pharmacy_Inventory
where Drug_Name = 'Paracetamol'
and DateOfExpire > '2026-01-01';

explain
select *
from Pharmacy_Inventory
where Drug_Name like '%para%';
-- trường hợp này index bị vô hiệu hóa vì:
-- dấu % đứng đầu khiến hệ quản trị không xác định được điểm bắt đầu tìm kiếm
-- dẫn đến phải quét toàn bộ bảng (type = ALL)
-- gây chậm khi dữ liệu lớn (hàng triệu dòng)

create fulltext index idx_ft_drug on Pharmacy_Inventory(Drug_Name);

select *
from Pharmacy_Inventory
where match(Drug_Name) against ('para');
