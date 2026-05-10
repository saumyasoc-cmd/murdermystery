-- sql murder mystery solution
-- case date: jan 15, 2018
-- location: sql city

-- first checking the actual crime report
select *
from crime_scene_report
where date = 20180115
  and city = 'SQL City'
  and type = 'murder';

-- got info that there were 2 witnesses
-- one lived on northwestern dr and the other was annabel from franklin ave

-- finding witness 1
select *
from person
where address_street_name = 'Northwestern Dr'
order by address_number desc;

-- turns out its morty schapiro
-- finding annabel
select *
from person
where name like '%Annabel%'
  and address_street_name = 'Franklin Ave';

-- now checking both thier interviews
select *
from interview
where person_id in (14887, 16371);

-- clues:
-- get fit now gym bag
-- membership started with 48Z
-- gold member
-- lisence plate had H42W
-- finding matching gym members
select *
from get_fit_now_member
where id like '48Z%'
  and membership_status = 'gold';

-- now checking thier details
select *
from person
where id in (28819, 67318);

-- jeremy looked sus ngl

-- checking lisence plates
select *
from drivers_license
where plate_number like '%H42W%';

-- yep its (i found him but wouldnt write his name here or should i?)
--drumrolls its jeremy bowers haha
-- but wait there was a mastermind lol
-- jeremy said she was rich,red hair, drove a tesla model s
-- height around 65-67 inches
-- also attended sql symphony concert 3 times in dec 2017

select *
from drivers_license
where gender = 'female'
  and hair_color = 'red'
  and car_make = 'Tesla'
  and car_model = 'Model S'
  and height between 65 and 67;

-- now checking concert attendence
select *
from facebook_event_checkin
where event_name like '%SQL Symphony Concert%'
  and date like '201712%';

-- matched everything together and found the mastermind
--not exposing them here haha 
-- case solved fr