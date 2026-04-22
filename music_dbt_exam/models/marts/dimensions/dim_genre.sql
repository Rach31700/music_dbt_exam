{{config(materialized='table', tags=['star_schema'])}}
select genreid as genre_id,
       name as genre_name
  from {{source('music', 'GENRE')}}
