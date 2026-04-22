select distinct t.track_name,
       ar.artist_name
  from {{ref('dim_track')}} t
  join {{ref('dim_genre')}} g 
    on g.genre_id = t.genre_id
  join {{ref('dim_album')}} al 
    on al.album_id = t.album_id
  join {{ref('dim_artist')}} ar 
    on ar.artist_id = al.album_id
 where upper(g.genre_name) = 'ROCK'
   and upper(ar.country) = 'FRANCE'
