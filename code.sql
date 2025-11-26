create database if not exists retail_db;
use retail_db;
create table odi_cricket_data (
 player_name varchar(100),
 role varchar(50),
 total_runs int,
 strike_rate varchar(50),
 total_balls_faced int,
 total_wickets_taken int,
 total_runs_conceded int,
 total_overs_bowled int,
 total_matches_played int,
 matches_played_as_batter int,
 matches_played_as_bowler int,
 matches_won int,
 matches_lost int,
 player_of_match_awards int,
 team varchar(100),
 average varchar(50),
 percentage varchar(255)
 );
 drop table odi_cricket_data;
 select * from odi_cricket_data;
 desc table odi_cricket_data;
 show variables like 'local_infile';
 set global local_infile = 1;
 
 load data infile"C:\\ProgramData\\MySQL\\MySQL Server 8.0\\Uploads\\ODI_data.csv"
 into table odi_cricket_data
 fields terminated by ','
 lines terminated by '\n'
 ignore 1 rows;
 
 select * from odi_cricket_data;
 
 select player_name, role,
  case
  when role ='batter' then 'batsman'
  when role ='bowler' then 'bowler'
  else 'all-rounder'
  end as player_category
  from odi_cricket_data;
  
  select player_name, total_runs,
  case 
  when total_runs >= 10000 then 'legend'
  when total_runs between 5000 and 9999 then 'great player'
  when total_runs between 1000 and 4999 then 'average player'
  else 'newcomer'
  end as player_class
  from odi_cricket_data;
  
  SELECT player_name, total_wickets_taken,
  CASE
  WHEN total_wickets_taken >= 300 THEN 'Elite Bowler'
  WHEN total_wickets_taken BETWEEN 100 AND 299 THEN 'Experienced Bowler'
  WHEN total_wickets_taken BETWEEN 50 AND 99 THEN 'Developing Bowler'
  ELSE 'Part-Time Bowler'
 End AS bowling_category 
 From odi_cricket_data;
 
 SELECT player_name, matches_won,
 CASE
WHEN matches_won >= 300 THEN 'Match Winner'
 WHEN matches_won BETWEEN 200 AND 299 THEN 'Consistent Performer'
 WHEN matches_won BETWEEN 100 AND 199 THEN 'Contributor'
 ELSE 'Less Impactful'
 END AS match_impact
 FROM odi_cricket_data;
 
 SELECT player_name, player_of_match_awards,
 CASE
WHEN player_of_match_awards >= 30 THEN 'Superstar'
WHEN player_of_match_awards BETWEEN 15 AND 29 THEN 'Key Player'
WHEN player_of_match_awards BETWEEN 5 AND 4 THEN 'Occasional
Star'
ELSE 'Rare Winner'
END AS award_category
FROM odi_cricket_data;

update odi_cricket_data
set strike_rate = substring_index(strike_rate,".",2);

update odi_cricket_data
set average = substring_index(average,".",2);

Select * from odi_cricket_data; 

select player_name,team,total_runs,strike_rate FROM odi_cricket_data WHERE role = "batter" order by total_runs DESC LIMIT 10;

select player_name,team,total_wickets_taken,total_runs_conceded,total_overs_bowled from odi_cricket_data WHERE total_wickets_taken >0 ORDER BY total_wickets_taken desc limit 10;

INSERT INTO odi_cricket_data(player_name,role,total_runs,strike_rate,total_balls_faced,
total_wickets_taken,total_runs_conceded,total_overs_bowled,
total_matches_played,matches_played_as_batter,matches_played_as_bowler,
matches_won,matches_lost,player_of_match_awards,team,average,percentage
)
VALUES ('New player','batter',5000,85.50,6000,0,0,0,200,200,0,120,80,15,'india',45.5,50.75);

update odi_cricket_data set strike_rate = 90.25 where player_name = 'V Kholi';

update odi_cricket_data set total_runs = total_runs + 75,total_balls_faced = total_balls_faced + 80 where player_name ='RG Sharma';

update odi_cricket_data set role = 'all-rounder' where total_runs>1000 and total_wickets_taken> 50;

delete from odi_cricket_data where total_matches_played<50;

update odi_cricket_data set strike_rate = null,average = null where strike_rate < 0 or average < 0;

delete from odi_cricket_data where matches_won = 0;

update odi_cricket_data set average = 0 where total_matches_played = 0;

update odi_cricket_data set total_wickets_taken = total_wickets_taken +5 where role = 'bowler' and team ='australia';