Select * from spotify;

Select count(distinct artist) from spotify;


Select distinct album_type from spotify;


select max(duration_min) from spotify;

select min(duration_min) from spotify;



Select * from spotify
where duration_min = 0

DELETE from spotify
where duration_min = 0


Select distinct channel from spotify;

-- Practice Questions

--1.Retrieve the names of all tracks that have more than 1 billion streams.

Select * from spotify
where stream > 1000000000;

--2.List all albums along with their respective artists.
Select 
  DISTINCT album,artist
from spotify
order by 1


--3.Get the total number of comments for tracks where licensed = TRUE.
Select * from spotify 
where licensed = 'true'

--  OR
Select 
      SUM(comments) as total_comments
from spotify 
where licensed = 'true'


--4.Find all tracks that belong to the album type single.
Select * from spotify 
where album_type = 'single'




--5.Count the total number of tracks by each artist.


Select 
     artist,
	 count(*) as total_no_songs
from spotify
group by 1
order by 2




--6.Calculate the average danceability of tracks in each album.
Select  
     album,
	 avg(danceability) as avg_danceability
from spotify
group by 1
order by 2




--7.Find the top 5 tracks with the highest energy values.

Select 
     track,
	 MAX(energy)
from spotify
group by 1
order by 2 desc 
limit 5




--8.List all tracks along with their views and likes where official_video = TRUE.
Select 
     track,
	 sum(views) as total_views,
	 sum(likes) as total_likes
from spotify
where official_video = 'true'
group by 1
order by 2 desc
limit 5

--9.For each album, calculate the total views of all associated tracks.
SELECT 
      album,
	  track,
	  sum(views)
from spotify
group by 1,2
order by 3 desc


--10.Retrieve the track names that have been streamed on Spotify more than YouTube.
SELECT * from 
(SELECT 
       track,
	   COALESCE(sum(case when most_played_on = 'Youtube' then stream END),0) as streamed_on_youtube,
       COALESCE(sum(case when most_played_on = 'Spotify' then stream END),0) as streamed_on_Spotify
from spotify
group by 1
) as t1
where  
    streamed_on_Spotify > streamed_on_youtube
	and
	streamed_on_youtube <> 0



--11.Find the top 3 most-viewed tracks for each artist using window functions.
WITH ranking_artist
AS
(SELECT
       artist,
	   track,
	   sum(views) as total_view,
	   Dense_rank() over(partition by artist order by sum(views) desc) as rank
from spotify
group by 1, 2
order by 1,3 desc
)
select * from ranking_artist
where rank <= 3


--12.Write a query to find tracks where the liveness score is above the average.
Select 
     track,
	 artist,
	 liveness
from spotify
where liveness > (select avg(liveness) from spotify)



--13.Use a WITH clause to calculate the difference between the highest and lowest energy values for tracks in each album.

with cte as (
    select
        album,
        max(energy) as high_energy,
        min(energy) as low_energy
    from spotify
    group by 1
)

select
    album,
    high_energy - low_energy as energy_diff
from cte
order by 2 desc;











