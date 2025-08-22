---Human Traffic of Stadium---

create table stadium (
id int,
visit_date date,
no_of_people int
);

insert into stadium
values (1,'2017-07-01',10)
,(2,'2017-07-02',109)
,(3,'2017-07-03',150)
,(4,'2017-07-04',99)
,(5,'2017-07-05',145)
,(6,'2017-07-06',1455)
,(7,'2017-07-07',199)
,(8,'2017-07-08',188);





with cte1 as 
(Select *  
,lag(no_of_people,1,0) over ( order by visit_date ) as prev_one_day_cnt
,lag(no_of_people,2,0) over ( order by visit_date ) as prev_two_day_cnt
,lead(no_of_people,1,0) over ( order by visit_date ) as next_one_day_cnt
,lead(no_of_people,2,0) over ( order by visit_date ) as next_two_day_cnt
from stadium)

Select visit_date,no_of_people
from cte1 
where no_of_people >= 100 and
      ( 
	    ( prev_one_day_cnt >=100 and prev_two_day_cnt>=100 )
		or
	    ( prev_one_day_cnt >=100 and next_one_day_cnt>=100 )
		or
		(next_one_day_cnt>=100 and next_two_day_cnt>=100)
	  );