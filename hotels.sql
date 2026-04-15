with hotels as(
SELECT * FROM hoteldb.`2018`
union
SELECT * FROM hoteldb.`2019`
union
SELECT * FROM hoteldb.`2020`)

-- hotel revenue
-- select
-- `arrival_date_year`,
-- `hotel`,
-- round(sum((`stays_in_week_nights`+`stays_in_weekend_nights`)*`adr`),2) as revenue 
-- from `hotels`
-- group by `arrival_date_year`,`hotel`;

-- market segment
select * from hotels
left join hoteldb.market_segment
on hotels.`market_segment` = market_segment.`market_segment`
left join hoteldb.meal_cost
on hotels.`meal` = meal_cost.`meal`