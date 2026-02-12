-- List all competitions with category names.
select c.competition_name,cat.category_name from Competitions c 
left join Categories cat 
on c.category_id=cat.category_id

-- Count the number of competitions in each category.
   select category_id,count( competition_name)as number_of_competitions 
   from Competitions
   group by category_id

--Find competitions of type ‘doubles’.
	select * from Competitions
	where type='doubles'
--Get competitions in a specific category (e.g., ITF Men).
	select c.competition_name from Competitions c 
	left join Categories cat 
	on c.category_id=cat.category_id
	where cat.category_name='ITF Men'

--Identify parent competitions and their sub-competitions.
SELECT 
    parent.competition_id as parent_id,
    parent.competition_name as parent_name,
    child.competition_id as child_id,
    child.competition_name as child_name
FROM Competitions parent
INNER JOIN Competitions child ON parent.competition_id = child.parent_id
WHERE child.parent_id IS NOT NULL;

-- NOTE: This query returns 0 rows in the current dataset because the 
-- SportRadar trial API only returns current competitions without their 
-- historical parent tournaments. In a production environment with complete 
-- data, this query would show the tournament hierarchy.


--Analyze the distribution of competition types by category.

select cat.category_name,c.type,count(competition_id)as number_of_competitions_per_Category
from Competitions c 
left join Categories cat 
on c.category_id=cat.category_id
group by cat.category_name,c.type
order by cat.category_name

--List all top-level competitions (no parent).
select  competition_id,competition_name,type,gender,category_id 
from Competitions
where parent_id is null

--2.Venue Analysis:

--List all venues along with their associated complex names

select v.venue_name,c.complex_name from venues v 
left join Complexes c 
on v.complex_id=c.complex_id

--Count the number of venues in each complex.

select c.complex_name,count(distinct v.venue_id)as number_of_venues from Complexes c 
left join Venues v 
on c.complex_id=v.complex_id
group by c.complex_name
order by complex_name

--Get details of venues in a specific country.
--here sepcific country name is not present so i am assuming country='Australia'

select country_name,city_name,timezone,venue_name from venues 
where lower(country_name)='australia'

--Identify all venues with their timezones.
select venue_name,timezone from venues

--Find complexes with more than one venue.
select c.complex_name from Complexes c 
left join Venues v 
on c.complex_id=v.complex_id
group by c.complex_name
having count(distinct v.venue_id)>1
order by complex_name

--List venues grouped by country.

SELECT 
    country_name,
    STRING_AGG(CAST(venue_name AS VARCHAR(MAX)), ',') 
        WITHIN GROUP (ORDER BY venue_name) AS venues
FROM venues
GROUP BY country_name;


--Find all venues for a specific complex.
	
   --here name of specific complex is not mention so i am assuming complex name as Nacional)
	select c.complex_name,v.venue_name from Complexes c 
	left join venues v 
	on c.complex_id=v.complex_id
	where c.complex_name='Nacional'

--Competitor Ranking Analysis:

--Get all competitors with their rank and points.

select c.name as competitor_name,cr.rank,cr.points from Competitors c
left join Competitor_Rankings cr 
on c.competitor_id=cr.competitor_id
order by competitor_name

--Find competitors ranked in the top 5.verify pls
select c.name as competitor_name,cr.rank from Competitors c
left join Competitor_Rankings cr 
on c.competitor_id=cr.competitor_id
where cr.rank<=5
order by rank

--List competitors with no rank movement (stable rank).
select c.name as competitor_name from Competitors c
left join Competitor_Rankings cr 
on c.competitor_id=cr.competitor_id
where cr.movement=0

--Get the total points of competitors from a specific country.
 --here country name is not mention so i am assuming country='Croatia'

 select c.country,sum(cr.points)as total_points from Competitors c 
 left join Competitor_Rankings cr 
 on c.competitor_id=cr.competitor_id
 where c.country='Croatia'
 group by c.country

 --Count competitors per country.

 select country,count(competitor_id)as number_of_competitors_per_country
 from Competitors
 group by country

--Find competitors with the highest points in the current week.

SELECT TOP 1
    c.competitor_id,
    c.name,
    c.country,
    cr.rank,
    cr.points,
    cr.movement,
    cr.competitions_played
FROM Competitors c
left JOIN Competitor_Rankings cr ON c.competitor_id = cr.competitor_id
ORDER BY cr.points DESC;
