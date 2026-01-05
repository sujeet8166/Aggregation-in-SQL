use world;

## Question1: Count how many cities are there in each country?
select CountryCode, count(*) as CityCount
from City
group by CountryCode;

## Question2: Display all continents having more than 30 countries.
select Continent, count(*) as CountryCount
from Country
group by Continent
having count(*) > 30;

## Question3: List regions whose total population exceeds 200 million.
select Region, sum(Population) as TotalPopulation
from Country
group by Region
having sum(Population) > 200000000;

## Question4: Find the top 5 continents by average GNP per country.
select Continent, avg(GNP) as AvgGNP
from Country
group by Continent
order by AvgGNP desc
limit 5;

## Question5: Find the total number of official languages spoken in each continent.
select c.Continent, count(distinct cl.language) as OfficialLanguages
from Country c
join CountryLanguage cl on c.code = cl.CountryCode
where cl.IsOfficial = 'T'
group by c.Continent;

## Question6: Find the maximum and minimum GNP for each continent.
select Continent, max(GNP) as MaxGNP, min(GNP) as MinGNP
from Country
group by Continent;

## Question7: Find the country with the highest average city population.
select c.name as CountryName, avg(ci.Population) as AvgCityPopulation
from Country c
join City ci on c.code = ci.CountryCode
group by c.name
order by AvgCityPopulation desc
limit 1;

## Question8: List continents where the average city population is greater than 200,000.
select c.Continent, avg(ci.Population) as AvgCityPopulation
from Country c
join City ci on c.code = ci.CountryCode
group by c.Continent
having avg(ci.Population) > 200000;

## Question9: Find the total population and average life expectancy for each continent, ordered by average life expectancy descending.
select Continent, sum(Population) as TotalPopulation, avg(LifeExpectancy) as AvgLifeExpectancy
from Country
group by Continent
order by AvgLifeExpectancy desc;

## Question10: Find the top 3 continents with the highest average life expectancy, but only include those where the total population is over 200 million.
select Continent, avg(LifeExpectancy) as AvgLifeExpectancy, sum(Population) as TotalPopulation
from Country
group by Continent
having sum(Population) > 200000000
order by AvgLifeExpectancy desc
limit 3;

