select distinct p.playlist_name
  from {{ref('fac_track_playlist')}} f
  join {{ref('dim_track')}} t
    on t.track_id = f.track_id
  join {{ref('dim_album')}} al
    on al.album_id = t.album_id
  join {{ref('dim_artist')}} ar
    on ar.artist_id = al.artist_id
  join {{ref('dim_playlist')}} p
    on p.playlist_id = f.playlist_id
 where ar.birthyear < 1990 
