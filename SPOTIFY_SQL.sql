-- advance sql project 

CREATE TABLE spotify (
    artist VARCHAR(255),
    track VARCHAR(255),
    album VARCHAR(255),
    album_type VARCHAR(50),
    danceability FLOAT,
    energy FLOAT,
    loudness FLOAT,
    speechiness FLOAT,
    acousticness FLOAT,
    instrumentalness FLOAT,
    liveness FLOAT,
    valence FLOAT,
    tempo FLOAT,
    duration_min FLOAT,
    title VARCHAR(255),
    channel VARCHAR(255),
    views FLOAT,
    likes BIGINT,
    comments BIGINT,
    licensed BOOLEAN,
    official_video BOOLEAN,
    stream BIGINT,
    energy_liveness FLOAT,
    most_played_on VARCHAR(50)
);


select  count(*) from spotify;

select count(distinct artist) from spotify;

select max(duration_min) from spotify;

select min(duration_min) from spotify;

select * from  spotify
where duration_min = 0;

delete from spotify
where duration_min = 0;



-- easy level  question 
--Q1. Retrieve the names of all tracks that have more than 1 billion streams.

SELECT FROM SPOTIFY
where stream < 1000000000


--Q2 list all albums along with their respective artists

select distinct album,artist
from spotify
order by 1
								
select distinct album
from spotify
group by 1


--Q3 Get the total number of comments for tracks where licensed = TRUE.
			
select 
sum (comments) as total_comments
from spotify
where licensed = 'true'

--Q4find all the track that belong to the albums type single

select * from spotify 
where album_type = 'single'

-- Q5Count the total number of tracks by each artist.

select 
artist,
count (*) as total_no_songs
from spotify
group by artist 
order by 2 

-- medium level questions

 --Q1 Calculate the average danceability of tracks in each album.  


select 
     album,
	 avg(danceability) as avg_danceability
	 
from spotify
group by 1
order by 2 desc

 -- Q7 find the top 5 track with the highest energy value.
 select distinct track,
  max(energy)
 from spotify
 group by 1
 order by 2 desc 
 limit 5

 --Q8 list all the track with their views and likes where official_video = true

 select  track,
 sum(views) as total_views,
 sum(likes) as total_likes
 from spotify
 -- where official_video = 'true'
 group by 1
  order by 2 desc
  limit 5


--Q8 For each album, calculate the total views of all associated tracks.
  
 select 
      album,
	  track,  
     sum(views) as total_view
 from spotify
 group by 1, 2
 order by 3 desc

 --Q10 Retrieve the track names that have been streamed on Spotify more than YouTube.
  select * from
(select
     track,
	  -- most_played_on, 
	 
 coalesce(sum(case when most_played_on = 'youtube' then stream end),0) as streamed_on_youtube,
	coalesce(sum(case when most_played_on = 'spotify' then stream end),0) as streamed_on_spotify
	  
from spotify
group by 1
) as t1

where streamed_on_spotify > streamed_on_youtube
and
streamed_on_youtube <> 0


--Q11 Find the top 3 most-viewed tracks for each artist using window functions.
with ranking_artist
as
(select 
        artist,
		track,
	  sum(views) as total_views,
	  dense_rank() over(partition by artist order by sum(views)desc)as rank
from spotify
group by 1 ,2
order by 1 ,3
)
	select * from ranking_artist
where rank <= 3

-- Q12 Write a query to find tracks where the liveness score is above the average.


select 
    track,
	artist,
	liveness
from spotify
where liveness > 0.19
 
     
from spotify

-- Q13 Use a WITH clause to calculate the difference between the highest and lowest energy values for tracks in each album.
WITH CTE
AS

(SELECT 
     ALBUM,
	 MAX(ENERGY) AS HIGHEST_ENERGY,
	 MAX(ENERGY)AS LOWEST_ENERGY
FROM SPOTIFY
GROUP BY 1
)
SELECT ALBUM,
HIGHEST_ENERGY - LOWEST_ENERGY AS ENERGY_DIFF
FROM CTE
ORDER BY 2 DESC


