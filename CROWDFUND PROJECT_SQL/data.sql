select * from crowdfunding_project;
select * from category_done;
select * from creator_done;
select * from location_done;


truncate table crowdfunding_project;

alter table category_done
rename column ï»¿id to id;
