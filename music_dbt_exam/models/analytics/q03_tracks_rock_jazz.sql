select distinct t.track_name,
       t.composer,
       g.genre_name
  from {{ref('dim_track')}} t
  join {{ref('dim_genre')}} g
    on g.genre_id = t.genre_id
 where upper(g.genre_name) in ('ROCK', 'JAZZ') 
