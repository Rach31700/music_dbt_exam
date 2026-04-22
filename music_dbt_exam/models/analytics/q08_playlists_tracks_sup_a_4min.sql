select distinct p.playlist_name
  from {{ref('fac_track_playlist')}} f
  join {{ref('dim_playlist')}} p
    on p.playlist_id = f.playlist_id
 where f.milliseconds > 240000
