select * from crowdfunding_project p
join calendar as cal on cal.created_date=p.created_date
join location_done as l on l.id=p.location_id
join creator_done as c on p.creator_id=c.id
join category_done as cg on cg.ï»¿id=p.category_id