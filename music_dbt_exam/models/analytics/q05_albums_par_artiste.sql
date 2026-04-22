select ar.artist_name,
       count(distinct al.album_id) as nb_albums
  from {{ref('dim_track')}} t
  join {{ref('dim_album')}} al  
    on al.album_id = t.album_id
  join {{ref('dim_artist')}} ar  
    on ar.artist_id = al.artist_id
group by ar.artist_name
