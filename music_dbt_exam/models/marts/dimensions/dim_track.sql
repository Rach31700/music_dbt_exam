{{config(materialized='table', tags=['star_schema'])}}
select t.trackid as track_id,
       t.name as track_name,
       t.composer,
       da.album_id,
       dg.genre_id,
       dm.mediatype_id
from {{source('music', 'TRACK')}} t
join {{ref('dim_album')}} da
  on da.album_id = t.albumid
join {{ref('dim_genre')}} dg
  on dg.genre_id = t.genreid
join {{ref('dim_mediatype')}} dm
  on dm.mediatype_id = t.mediatypeid
