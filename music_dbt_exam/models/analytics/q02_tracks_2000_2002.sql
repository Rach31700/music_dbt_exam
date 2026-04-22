select distinct t.track_name,
       a.album_title,
       a.prod_year
  from {{ref('dim_track')}} t
  join {{ref('dim_album')}} a
    on a.album_id = t.album_id
 where a.prod_year in (2000, 2002)
