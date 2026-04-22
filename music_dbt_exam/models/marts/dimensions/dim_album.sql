{{config(materialized='table', tags=['star_schema'])}}
select a.albumid as album_id,
       a.title as album_title,
       da.artist_id,
       a.prod_year,
       a.cd_year
  from {{source('music', 'ALBUM')}} a
  join {{ref('dim_artist')}} da
    on da.artist_id = a.artistid
