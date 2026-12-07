# Spotify_data_Analysis
## Overview
This project involves analyzing a Spotify dataset with various attributes about tracks, albums, and artists using **SQL**. It covers an end-to-end process of normalizing a denormalized dataset, performing SQL queries of varying complexity (easy, medium, and advanced), and optimizing query performance. The primary goals of the project are to practice advanced SQL skills and generate valuable insights from the dataset.

```sql
-- create table
DROP TABLE IF EXISTS spotify;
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
```
## Project Steps

### 1. Data Exploration
Before diving into SQL, it’s important to understand the dataset thoroughly. The dataset contains attributes such as:
- `Artist`: The performer of the track.
- `Track`: The name of the song.
- `Album`: The album to which the track belongs.
- `Album_type`: The type of album (e.g., single or album).
- Various metrics such as `danceability`, `energy`, `loudness`, `tempo`, and more.

### 4. Querying the Data
After the data is inserted, various SQL queries can be written to explore and analyze the data. Queries are categorized into **easy**, **medium**, and **advanced** levels to help progressively develop SQL proficiency.

#### Easy Queries
- Simple data retrieval, filtering, and basic aggregations.
  
#### Medium Queries
- More complex queries involving grouping, aggregation functions, and joins.
  
#### Advanced Queries
- Nested subqueries, window functions, CTEs, and performance optimization.


  
---

## 13 Practice Questions

1. **Retrieve the names of all tracks that have more than 1 billion streams.**
'''sql
Select * from spotify
where stream > 1000000000;
'''




2. **List all albums along with their respective artists.**
'''sql
Select 
  DISTINCT album,artist
from spotify
order by 1
'''


3. **Get the total number of comments for tracks where `licensed = TRUE`.**
'''sql
Select * from spotify 
where licensed = 'true'

--  OR
Select 
      SUM(comments) as total_comments
from spotify 
where licensed = 'true'
'''


4. **Find all tracks that belong to the album type `single`.**
'''sql
Select * from spotify 
where album_type = 'single'
'''



5. **Count the total number of tracks by each artist.**
'''sql

Select 
     artist,
	 count(*) as total_no_songs
from spotify
group by 1
order by 2
'''


6. **Calculate the average danceability of tracks in each album.**
'''sql
Select  
     album,
	 avg(danceability) as avg_danceability
from spotify
group by 1
order by 2
'''


7. **Find the top 5 tracks with the highest energy values.**
'''sql

Select 
     track,
	 MAX(energy)
from spotify
group by 1
order by 2 desc 
limit 5
'''




8. **List all tracks along with their views and likes where `official_video = TRUE`.**
'''sql
Select 
     track,
	 sum(views) as total_views,
	 sum(likes) as total_likes
from spotify
where official_video = 'true'
group by 1
order by 2 desc
limit 5
'''




9. **For each album, calculate the total views of all associated tracks.**
'''sql
SELECT 
      album,
	  track,
	  sum(views)
from spotify
group by 1,2
order by 3 desc

'''




10.**Retrieve the track names that have been streamed on Spotify more than YouTube.**
'''sql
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
'''





11.** Find the top 3 most-viewed tracks for each artist using window functions.**
'''sql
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
'''






12. **Write a query to find tracks where the liveness score is above the average.**
'''sql
Select 
     track,
	 artist,
	 liveness
from spotify
where liveness > (select avg(liveness) from spotify)
'''




13. **Use a `WITH` clause to calculate the difference between the highest and lowest energy values for tracks in each album.**
'''sql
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
'''






