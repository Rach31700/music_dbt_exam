select g.genre_name,
       sum(f.milliseconds) as total_duration
  from {{ref('fac_track_playlist')}} f 
  join {{ref('dim_track')}} t
    on t.track_id = f.track_id
  join {{ref('dim_genre')}} g
    on g.genre_id = t.genre_id
  join {{ref('dim_album')}} a
    on a.album_id = t.album_id
 where a.prod_year between 2000 and 2009
group by g.genre_name
order by total_duration desc
limit 1
