{{config(materialized='table', tags=['star_schema'])}}
select playlistid as playlist_id,
       name as playlist_name
  from {{source('music', 'PLAYLIST')}}
