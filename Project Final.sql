Select * From Boxoffice;
Select * From Director;
Select * From Genre;
Select * From Language;

#Question 1 - Write a query to get Total films released ?
Select count(Title) As Number_Of_Films From boxoffice;


#Question 2 - Write a query to get Total budget ?
Select sum(Budget) as Total_Budget From boxoffice;


#Question 3 - Write a query to get Total worldwide collection ?
Select Round(Sum(Worldwide_Collection_in_Crores), 2) as Total_Collection from boxoffice;


#Question 4 - Write a query to get Total First day collection worldwide ?
Select sum(First_Day_Collection_Worldwide) as Total_First_DayCollection from boxoffice;


#Question 5 - Write a query to get Total Overseas collection ?
Select sum(Overseas_Collection) as Total_Overseas_Collection From boxoffice;


#Question 6 - Write a query to get Total India Gross collection ?
Select sum(India_Gross_Collection) as Total_India_Collection From boxoffice;


#Question 7 -  Top 10 films based on world wide collections. Display films, collections ?
Select Title, Worldwide_Collection_in_Crores as Total_Collection From boxoffice
Order By Total_Collection Desc
Limit 10;


#Question 8 - Total Number of films released by year?
Select Year(Release_Date) as Year, count(Title) as Number_Of_Films From boxoffice
Group By Year(Release_Date)
Order By Year;


#Question 9 - Top 10 filmsbased on india collections. Display films, collections ?
Select Title, India_Gross_Collection as Total_Indian_Collection From boxoffice
Order By Total_Indian_Collection Desc
Limit 10;


#Question 10 - Top 10 filmsbased on overses collections. Display films, collections ? 
Select Title, Overseas_Collection as Total_Overseas_Collection From boxoffice
Order By Total_Overseas_Collection Desc
Limit 10;


#Question 11 - Top 10 filmsbased on firstday collections. Display films, collections ?
Select Title, First_Day_Collection_Worldwide as Total_FirstDay_Collection From boxoffice
Order By Total_FirstDay_Collection Desc
Limit 10;


#Question 12 - Weekday wise films released, Display week name and number of films released ?
Select Week_Name, count(Title) as Number_Of_Films From boxoffice
Where Week_Name in ('Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday')
Group By Week_Name;                                                                             #Not sure if Friday is included in Weekdays or not.


#Question 13 - Write a query to get OTT platofrm wise movies count ?
Select OTT_Platform, count(Title) As Number_Of_Films From boxoffice
Group By OTT_Platform
Order By Number_Of_Films Desc;


#Question 14 - Top 10 Directors by films released ? 
Select b.Director, count(a.Title) as Number_Of_Films From boxoffice a
Join director b On a.DirectorID = b.DirectorID
Group By b.Director
Order By Number_Of_Films Desc
Limit 10;


#Question 15 - Top 10 directors by world wide collection ?
Select b.Director, sum(a.Worldwide_Collection_in_Crores) as Worldwie_Collections From boxoffice a
Join director b On a.DirectorID = b.DirectorID
Group By b.Director
Order By Worldwie_Collections Desc
Limit 10;


#Question 16 - Top 10 lead actors by world wide collection ?
Select Lead_Actor_Actress, sum(Worldwide_Collection_in_Crores) as Worldwide_Collections From boxoffice
Group By Lead_Actor_Actress
Order By Worldwide_Collections Desc
Limit 10;


#Question 17 - Top 10 movies by IMDb rating ?
Select Title, IMDb_Rating From boxoffice
Order By IMDb_Rating Desc
Limit 10;


#Question 18 - Bottom 10 movies by IMDb rating ? 
Select Title, IMDb_Rating From boxoffice
Order By IMDb_Rating Asc
Limit 10;


#Question 19 - Write a query to get Top 5 longest run time movies ?
Select * From (Select *, Dense_Rank() Over(Order By Runtime_mins Desc) as RNK
From ( Select Title, Runtime_mins From boxoffice) A) B
Where RNK <= 5;


#Question 20 - Write a query to get 5 shortest run time movies ?
Select * From (Select *, Dense_Rank () Over(Order By Runtime_mins Asc) as RNK
From ( Select Title, Runtime_mins From boxoffice) A) B
Where RNK <= 5;


#Question 21 - Top 7 movies by world wide collection in Bollywood ?
Select * From (Select *, Dense_Rank () Over (Order By Worldwide_Collections Desc) as RNK 
From (Select Title, Worldwide_Collection_in_Crores as Worldwide_Collections From boxoffice Where Industry = 'Bollywood') A) B
Where RNK <= 7;


#Question 22 - Top 7 movies by world wide collection in Tollywood ? 
Select * From (Select *, Dense_Rank () Over (Order By Worldwide_Collections Desc) as RNK 
From (Select Title, Worldwide_Collection_in_Crores as Worldwide_Collections From boxoffice Where Industry = 'Tollywood') A) B
Where RNK <= 7;


#Question 23 - Top 7 movies by world wide collection in Kollywood ?
Select * From (Select *, Dense_Rank () Over (Order By Worldwide_Collections Desc) as RNK 
From (Select Title, Worldwide_Collection_in_Crores as Worldwide_Collections From boxoffice Where Industry = 'Kollywood') A) B
Where RNK <= 7;


#Question 24 -  Top 7 movies by world wide collection in Sandalwood ?
Select * From (Select *, Dense_Rank () Over (Order By Worldwide_Collections Desc) as RNK 
From (Select Title, Worldwide_Collection_in_Crores as Worldwide_Collections From boxoffice Where Industry = 'Sandalwood') A) B
Where RNK <= 7;


#Question 25 - Top7 movies by world wide collection in Mollywood ?
Select * From (Select *, Dense_Rank () Over (Order By Worldwide_Collections Desc) as RNK 
From (Select Title, Worldwide_Collection_in_Crores as Worldwide_Collections From boxoffice Where Industry = 'Mollywood') A) B
Where RNK <= 7;


#Question 26 - Write query to display industry and verdict wise films count ?
Select Industry, Verdict, count(Title) as Number_Of_Films, 
Dense_Rank () Over(Partition by Industry Order By count(Title) Desc) As RNK From boxoffice
Group By Industry, Verdict;


#Question 27 - Write query to get films based on budget in Bollowood ?
Select Title, Budget from boxoffice
Where Industry = 'Bollywood'
Order By Budget Desc;


#Question 28 - Write query to get films based on budget in Tollywood ?
Select Title, Budget from boxoffice
Where Industry = 'Tollywood'
Order By Budget Desc;


#Question 29 - Write query to get films based on budget in Kollywood ?
Select Title, Budget from boxoffice
Where Industry = 'Kollywood'
Order By Budget Desc;


#Question 30 - Write query to get films based on budget in Sandalwood ?
Select Title, Budget from boxoffice
Where Industry = 'Sandalwood'
Order By Budget Desc;


#Question 31 - Write query to get films based on budget in Mollywood ?
Select Title, Budget from boxoffice
Where Industry = 'Mollywood'
Order By Budget Desc;


#Question 32 - Top 5 movies by IMDb rating from Bollowood ?
Select * From (Select *, Dense_Rank () Over (Order By IMDb_Rating Desc) RNK 
From (Select Title, IMDb_Rating From boxoffice
Where Industry = 'Bollywood') A) B
Where RNK <= 5;


#Question 33 - Top 5 movies by IMDb rating from Kollywood ?
Select * From (Select *, Dense_Rank () Over (Order By IMDb_Rating Desc) RNK 
From (Select Title, IMDb_Rating From boxoffice
Where Industry = 'Kollywood') A) B
Where RNK <= 5;


#Question 34 -  Top 5 movies by IMDb rating from Tollywood ?
Select * From (Select *, Dense_Rank () Over (Order By IMDb_Rating Desc) RNK 
From (Select Title, IMDb_Rating From boxoffice
Where Industry = 'Tollywood') A) B
Where RNK <= 5;


#Question 35 - Top 5 movies by IMDb rating from Sandalwood ?
Select * From (Select *, Dense_Rank () Over (Order By IMDb_Rating Desc) RNK 
From (Select Title, IMDb_Rating From boxoffice
Where Industry = 'Sandalwood') A) B
Where RNK <= 5;


#Question 36 - Top 5 movies by IMDb rating from Mollywood ?
Select * From (Select *, Dense_Rank () Over (Order By IMDb_Rating Desc) RNK 
From (Select Title, IMDb_Rating From boxoffice
Where Industry = 'Mollywood') A) B
Where RNK <= 5;


#Question 37 - Write a query to get language wise budget ?
Select b.Language, Sum(a.Budget) as Total_Budget From boxoffice a 
Join Language b On a.LanguageID = b.LanguageID
Group By b.Language;


#Question 38 - Write a query to get language wise how many directors are there ?
Select b.Language,  count(distinct(a.DirectorID)) as Number_Of_Directors 
From boxoffice a
Join Language b On a.LanguageID = b.LanguageID 
Group By b.Language;


#Question 39 - Write a query to get language wise worldwide total collection ?
Select b.Language, Sum(a.Worldwide_Collection_in_Crores) as Total_Collections 
From boxoffice a 
Join Language b On a.LanguageID = b.LanguageID
Group By b.Language;


#Question 40 - Write a query to get language, lead actor/actress wise films they acted ?
Select a.Lead_Actor_Actress, b.Language, Count(a.LanguageID) as Total_Films From boxoffice a 
Join Language b On a.LanguageID = b.LanguageID
Group By a.Lead_Actor_Actress, b.Language
Order By b.Language;


#Question 41 - Write a query to get language, year wise films released ?
Select Distinct(Year(a.Release_Date)) as Year, b.Language, Count(a.LanguageID) 
as Number_Of_Films From boxoffice a 
Join Language b On a.LanguageID = b.LanguageID
Group By b.Language, Year(a.Release_Date)
Order By b.Language;


#Question 42 - Write a query to get films which was not released on overseas ?
Select Title From boxoffice
Where Overseas_Collection = 0;


#Question 43 - Write a query to get language wise top 3 longest runtime moves ?
Select * From (Select *, Dense_Rank () Over (Partition By b.Language Order By Runtime_mins Desc) 
As RNK From (Select a.Title, b.Language, a.Runtime_mins From boxoffice a
Join Language b On a.LanguageID = b.LanguageID) A) B
Where RNK <= 3;


#Question 44 - Write a query to get language wise bottom 5 shortest runtime moves ?
Select * From (Select *, Dense_Rank () Over (Partition By b.Language Order By Runtime_mins Asc) 
As RNK From (Select a.Title, b.Language, a.Runtime_mins From boxoffice a
Join Language b On a.LanguageID = b.LanguageID) A) B
Where RNK <= 3;


#Question 45 - Write a query to get language wise top 5 films based first day collections ?
Select * From (Select *, Dense_Rank () Over (Partition By b.Language Order By a.First_Day_Collection_Worldwide Desc) 
As RNK From (Select a. Title, b.Language, a.First_Day_Collection_Worldwide From boxoffice a
Join Language b On a.LanguageID = b.LanguageID) A) B
Where RNK <= 3;


#Question 46 - Write a query to get language wise top 5 films based India gross collections ?
Select * From (Select *, Dense_Rank () Over (Partition By b.Language Order By a.India_Gross_Collection Desc) 
As RNK From (Select a. Title, b.Language, a.India_Gross_Collection From boxoffice a
Join Language b On a.LanguageID = b.LanguageID) A) B
Where RNK <= 5;


#Question 47 -  Write a query to get language, Director wise films count ?
Select Director, Number_OF_Films, Language 
From (Select a.LanguageID, b.Director, count(a.LanguageID) As Number_Of_Films From boxoffice a
Join director b On a.DirectorID = b.DirectorID
Group By a.LanguageID, b.Director) X
Join language c On X.LanguageID = c.LanguageID
Order By Director;


#Question 48 - Write a query to get language wise OTT platform wise fims count ?
Select a.OTT_Platform, b.Language, Count(a.Title) as Number_Of_Films From boxoffice a 
Join Language b On a.LanguageID = b.LanguageID
Group By a.OTT_Platform, b.Language
Order By a.OTT_Platform;


#Question 49 - What are top 10 fimns based on language and first day collection ?
Select * From (Select *, Dense_Rank () Over (Partition By b.Language Order By a.First_Day_Collection_Worldwide Desc) 
as RNK From (Select a. Title, b.Language, a.First_Day_Collection_Worldwide From boxoffice a
Join Language b On a.LanguageID = b.LanguageID) A) B
Where RNK <=10;


#Question 50 - Write a query to get director wise number of fims released in from year 2017 to 2019 ?
Select Distinct(Year(a.Release_Date)) as Year, b.Director, Count(Title) as Number_Of_Films, a.Title From boxoffice a 
Join director b On a.DirectorID = b.DirectorID
Group By Year(a.Release_Date), b.Director, a.Title
Having Year Between 2017 and 2019
Order By Director;


#Questin 51 - Write a query to get director wise world wide collections ?
Select b.Director, Sum(a.Worldwide_Collection_in_Crores) as Total_Collections From boxoffice a 
Join Director b On a.DirectorID = b.DirectorID
Group By b.Director
Order By Total_Collections Desc;


#Question 52 - Write a query to get director wise first day world wide collections ?
Select b.Director, Sum(a.First_Day_Collection_Worldwide) as First_Day_Collections From boxoffice a 
Join Director b On a.DirectorID = b.DirectorID
Group By b.Director
Order By First_Day_Collections Desc;


#Question 53 - Write a query to get director wise India gross collections ?
Select b.Director, Sum(a.India_Gross_Collection) as India_Collections From boxoffice a 
Join Director b On a.DirectorID = b.DirectorID
Group By b.Director
Order By India_Collections Desc;


#Question 54 - Write a query to get director wise overseas collections ?
Select b.Director, Sum(a.Overseas_Collection) as Overseas_Collections From boxoffice a 
Join Director b On a.DirectorID = b.DirectorID
Group By b.Director
Order By Overseas_Collections Desc;


#Question 55 - Write a query to get director, lead actor/actress and number of films ?
Select b.Director, a.Lead_Actor_Actress, Count(a.Title) as Number_Of_Films From boxoffice a
Join director b On a.DirectorID = b.DirectorID
Group By b.Director, a.Lead_Actor_Actress
Order By b.Director;


#Question 56 - Write a query to get films which is having budget on between 150 crores and 277 crores ?
Select Title, Budget From boxoffice 
Where Budget Between 150 and 277
Order By Budget Desc;


#Question 57 - Write a query to get director, week name wise films released ?
Select b.Director, a.Week_Name, Count(Title) as Number_Of_Films From boxoffice a
Join director b On a.DirectorID = b.DirectorID
Group By b.Director, a.Week_Name
Order By b.Director;


#Question 58 - Write a query to get OTT platofrm and director wise films released ?
Select a.OTT_Platform, b.Director, Count(a.Title) as Number_Of_Films From boxoffice a 
Join director b On a.DirectorID = b.DirectorID
Group By a.OTT_Platform, b.Director
Order By a.OTT_Platform;


#Question 59 - Write a query to get director wise films released on Friday only ?
Select b.Director, a.Week_Name, Count(Title) as Number_Of_Films From boxoffice a
Join director b On a.DirectorID = b.DirectorID
Group By b.Director, a.Week_Name
Having a.Week_Name = 'Friday'
Order By b.Director;


#Question 60 - Write a query to get films based on IMDb reating between 6.5 and 7.7 ?
Select Title, IMDb_Rating From boxoffice
Where IMDb_Rating Between 6.5 And 7.7
Order By IMDb_Rating Desc;


#Question 61 - Write a query to get director, films and IMDb ratings?
Select b.Director, a.Title, a.IMDb_rating From boxoffice a
Join director b On a.DirectorID = b.DirectorID
Order By a.IMDb_Rating Desc;


#Question 62 - Write a query to get films with highest budget based flop verdict ?
Select Title, Verdict, Budget From boxoffice
Where Verdict = 'Flop'
Order By Budget Desc;


#Question 63 -  Write a query to get total number of directors ?
Select count(Director) As Number_Of_Directors From director;


#Question 64 - Write a query to get vedridct wise total films released ?
Select Verdict, count(Title) As Number_Of_Films From boxoffice
Group By Verdict
Order By Number_Of_Films Desc;


#Question 65 - Write a query to get top 10 directors based number of films ?
Select * From (Select *, Dense_Rank() Over(Order By Number_Of_Films Desc) As RNK 
From (Select b.Director, Count(a.Title) As Number_Of_Films From boxoffice a
Join director b On a.DirectorID = b.DirectorID
Group By b.Director) A) B
Where RNK <= 10;


#Quewstion 66 - Write a query to get top 5 directors based on world wide collections and also industry wise ?
Select * From (Select *, Dense_Rank () Over (Partition By a.Industry Order By a.Worldwide_Collection_in_Crores Desc) as RNK 
From (Select a.Industry, b.Director, a.Worldwide_Collection_in_Crores From boxoffice a
Join director b On a.DirectorID = b.DirectorID) A) B
Where RNK <= 5;


#Question 67 - Write a query to get top 3 directors based on India gross collections in Bollywood industry ?
Select * From (Select *, Dense_Rank () Over (Partition By a.Industry Order By a.India_Gross_Collection Desc) as RNK 
From (Select a.Industry, b.Director, a.India_Gross_Collection From boxoffice a
Join director b On a.DirectorID = b.DirectorID Where a.Industry = 'Bollywood') A) B
Where RNK <= 3;


#Question 68 - Write a query to get top 3 directors based on India gross collections in Tollywood industry?
Select * From (Select *, Dense_Rank () Over (Partition By a.Industry Order By a.India_Gross_Collection Desc) as RNK 
From (Select a.Industry, b.Director, a.India_Gross_Collection From boxoffice a
Join director b On a.DirectorID = b.DirectorID Where a.Industry = 'Tollywood') A) B
Where RNK <= 3;


#Question 69 - Write a query to get top 3 directors based on India gross collections in Mollywood industry?
Select * From (Select *, Dense_Rank () Over (Partition By a.Industry Order By a.India_Gross_Collection Desc) as RNK 
From (Select a.Industry, b.Director, a.India_Gross_Collection From boxoffice a
Join director b On a.DirectorID = b.DirectorID Where a.Industry = 'Mollywood') A) B
Where RNK <= 3;


#Question 70 - Write a query to get top 3 directors based on India gross collections in Kollywood industry?
Select * From (Select *, Dense_Rank () Over (Partition By a.Industry Order By a.India_Gross_Collection Desc) as RNK 
From (Select a.Industry, b.Director, a.India_Gross_Collection From boxoffice a
Join director b On a.DirectorID = b.DirectorID Where a.Industry = 'Kollywood') A) B
Where RNK <= 3;


#Question 71 - Write a query to get top 3 directors based on India gross collections in Sandalwood industry?
Select * From (Select *, Dense_Rank () Over (Partition By a.Industry Order By a.India_Gross_Collection Desc) 
As RNK From (Select a.Industry, b.Director, a.India_Gross_Collection From boxoffice a
Join director b On a.DirectorID = b.DirectorID Where a.Industry = 'Sandalwood') A) B
Where RNK <= 3;


#Question 72 - Write to get total number of genres?
Select Count(Genre) Number_Of_Genre From genre;


#Question 73 - Write query to get director, language, genre films count ?
Select Number_Of_Films, Director, Language, d.Genre From (Select Number_Of_Films, Director, c.Language, GenreID 
From (Select distinct(Count(a.Title)) As Number_Of_Films, a.LanguageID, a.GenreID, b.Director From boxoffice a
Join director b On a.DirectorID = b.DirectorID 
Group By b.Director, a.LanguageID, a.GenreID) X
Join language c On c.LanguageID = X.LanguageID) Y
Join genre d On d.GenreID = Y.GenreID
Order By Director;


#Question 74 - Write a query to genre wise budget ?
Select Sum(a.Budget) As Total_Budget, b.Genre From boxoffice a
Join genre b On a.GenreID = b.GenreID
Group By b.Genre
Order By Total_Budget Desc;


#Question 75 - Write a query to get genre wise first day worldwide collections ?
Select Round(Sum(a.First_Day_Collection_Worldwide), 2) As First_Day_Collections, b.Genre From boxoffice a
Join genre b On a.GenreID = b.GenreID
Group By b.Genre
Order By First_Day_Collections Desc;


#Question 76 - Write a query to get genre wise overseas collections ?
Select Round(Sum(a.Overseas_Collection), 2) As Overseas_Collections, b.Genre From boxoffice a
Join genre b On a.GenreID = b.GenreID
Group By b.Genre
Order By Overseas_Collections Desc;


#Question 77 - Write a query to get genre wise India gross collections ?
Select ROund(Sum(a.India_Gross_Collection), 2) As India_Collections, b.Genre From boxoffice a
Join genre b On a.GenreID = b.GenreID
Group By b.Genre
Order By India_Collections Desc;


#Question 78 -  Write a query to get genre wise top 2 longest run time movies ?
Select * From (Select *, Dense_Rank() Over(Partition By b.Genre Order By a.Runtime_mins Desc) 
As RNK From (Select a.Title, a.Runtime_mins, b.Genre From boxoffice a
Join genre b On a.GenreID = b.GenreID) X) Y
Where RNK <= 2
Order By Runtime_mins Desc;


#Question 79 - Write a query to get genre wise bottom shortest runtime movies ?
Select * From (Select *, Dense_Rank() Over(Partition By b.Genre Order By a.Runtime_mins Asc) 
As RNK From (Select a.Title, a.Runtime_mins, b.Genre From boxoffice a
Join genre b On a.GenreID = b.GenreID) X) Y
Where RNK <= 1
Order By Genre;


#Question 80 - Write a query to get verdict, genre wise films released ?
Select a.Verdict, b.Genre, Count(a.Title) As Number_Of_Films From boxoffice a
Join genre b On a.GenreID = b.GenreID
Group By a.Verdict, b.Genre
Order By Genre;


#Question 81 - Write a query to get genre, OTT platform wise films count ?
Select a.OTT_Platform, b.Genre, Count(a.Title) As Number_Of_Films From boxoffice a
Join genre b On a.GenreID = b.GenreID
Group By a.OTT_Platform, b.Genre
Order By OTT_Platform;


#Question 82 - Write a query to get genre wise films count ?
Select Count(a.Title) as Number_Of_Films, b.Genre From boxoffice a
Join genre b On a.GenreID = b.GenreID 
Group By b.Genre
Order By Genre;


#Question 83 - Write a query to get genre wise films count in Tollywood Industry ?
Select Count(a.Title) as Number_Of_Films, b.Genre From boxoffice a
Join genre b On a.GenreID = b.GenreID 
Where a.Industry = 'Tollywood'
Group By b.Genre
Order By Genre; 


#Question 84 - Write a query to get genre wise films count in Kollywood Industry ?
Select Count(a.Title) as Number_Of_Films, b.Genre From boxoffice a
Join genre b On a.GenreID = b.GenreID 
Where a.Industry = 'Kollywood'
Group By b.Genre
Order By Genre;


#Question 85 - Write a query to get genre wise films count in Mollywood Industry?
Select Count(a.Title) as Number_Of_Films, b.Genre From boxoffice a
Join genre b On a.GenreID = b.GenreID 
Where a.Industry = 'Mollywood'
Group By b.Genre
Order By Genre;


#Question 86 - Write a query to get genre wise films count in Bollywood Industry ?
Select Count(a.Title) as Number_Of_Films, b.Genre From boxoffice a
Join genre b On a.GenreID = b.GenreID 
Where a.Industry = 'Bollywood'
Group By b.Genre
Order By Genre;


#Question 87 - Write a query to get genre wise films count in Sandalwood Industry ?
Select Count(a.Title) as Number_Of_Films, b.Genre From boxoffice a
Join genre b On a.GenreID = b.GenreID 
Where a.Industry = 'Sandalwood'
Group By b.Genre
Order By Genre;


#Question 88 - Write a query to get lead actors/actress wise, genre and film count ?
Select Count(a.Title) as Number_Of_Films, a.Lead_Actor_Actress, b.Genre From boxoffice a
Join genre b On a.GenreID = b.GenreID 
Group By b.Genre, a.Lead_Actor_Actress
Order By Lead_Actor_Actress;


#Question 89 - Write a query to get 5th rank movie based on Worldwide total collections ?
With CTE As (Select Title, Worldwide_Collection_in_Crores, 
Dense_Rank() Over (Order By Worldwide_Collection_in_Crores Desc) As RNK From boxoffice)
			 Select * From CTE 
             Where RNK = 5;


#Question 90 - Write a query to get 5th rank movie by industry wise based on First day worldwide collections ?
With CTE As (Select Title, Industry, First_Day_Collection_Worldwide, 
Dense_Rank () Over (Partition By Industry Order By First_Day_Collection_Worldwide Desc) As RNK From boxoffice)
			 Select * From CTE 
             Where RNK = 5;
             
             
#Question 91 - Write a query to get 3rd rank movie by industry wise based on IMDb Ratings ?
With CTE As (Select Title, Industry, IMDb_Rating, 
Dense_Rank () Over (Partition By Industry Order By IMDb_Rating Desc) As RNK From boxoffice)
			 Select * From CTE
             Where RNK = 3;
             
             
#Question 92 - Write a stored procedure to get top 5 films based on India gross collections ?   
Delimiter && (
Create Procedure Top_N_Films
(In N Int)
Begin 
With CTE As (Select Title, India_Gross_Collection, Dense_Rank() Over (Order By India_Gross_Collection Desc) As RNK From boxoffice)
Select * From CTE 
Where RNK <= N;    
End;)
&&


Call Top_N_Films (5);


#Question 93 - Write a stored procedure to get industry, Budget and Worldwide total collections ? If we call any industry it will display industry, budget and wordwide total ?
Delimiter && (
Create Procedure Industry_Wise_Budget_and_WorldwideCollections
(In N Varchar (100))
Begin
Select Industry, Sum(Budget) As Total_Budget, Sum(Worldwide_Collection_in_Crores) As Total_Collections From boxoffice
Where Industry = N 
Group By Industry;
End;)
&&


Call Industry_Wise_Budget_and_WorldwideCollections ('Mollywood');


#Question 94 - Calculate YoY% Budget growth ?
With CTE As (Select Distinct(Year(Release_Date)) as Year, 
Sum(Budget) as Total_Budget From boxoffice Group By (Year(Release_Date)) Order By Year), 
	 CTE2 As (Select *, Lag (Total_Budget) Over (Order By Year) As YoY From CTE)
     Select *, Round(((Total_Budget - YoY) / YoY) * 100, 2) As YoYGrowth From CTE2
     
     
#Question 95 - Calculate YoY% Worldwide total collections growth ?
With CTE As (Select (Year(Release_Date)) as Year, Round(Sum(Worldwide_Collection_in_Crores), 2) 
as Total_Worldwide_Collection From boxoffice Group By (Year(Release_Date)) Order By Year),
	 CTE2 As (Select *, Lag (Total_Worldwide_Collection) Over (Order By Year) As YoY From CTE)
     Select Year, Total_Worldwide_Collection, 
     Round(((Total_Worldwide_Collection - YoY) / YoY) *100, 2) As YoYGrowth From CTE2
     
     
#Question 96 - Calculate YoY% Indian Gross colelctions growth ?
With CTE As (Select (Year(Release_Date)) as Year, Round(Sum(India_Gross_Collection), 2) 
as Total_India_Collection From boxoffice Group By (Year(Release_Date)) Order By Year),
	 CTE2 As (Select *, Lag (Total_India_Collection) Over (Order By Year) As YoY From CTE)
     Select Year, Total_India_Collection, Round(((Total_India_Collection - YoY) / YoY) *100, 2) As YoYGrowth From CTE2
     
     
#Question 97 - Create a stored procedure to get Total films count, world wide total collections ?
Delimiter $$ (
Create Procedure Total_Films_And_Collections()
Begin
Select Count(Title) As Number_Of_Films, Round(Sum(Worldwide_Collection_in_Crores), 2) As Total_Collections From boxoffice;
End;)
$$


Call Total_Films_And_Collections();
     
             