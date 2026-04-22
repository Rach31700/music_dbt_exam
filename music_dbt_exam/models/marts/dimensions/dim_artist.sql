{{config(materialized='table', tags=['star_schema'])}}
select artistid as artist_id,
       name as artist_name,
       birthyear,
       country
  from {{source('music', 'ARTIST')}}
