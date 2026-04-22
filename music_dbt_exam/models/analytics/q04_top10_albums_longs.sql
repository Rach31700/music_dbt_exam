select a.album_title,
       sum(f.milliseconds) as total_duration
  from {{ref('fac_track_playlist')}} f 
  join {{ref('dim_track')}} t
    on t.track_id = f.track_id
  join {{ref('dim_album')}} a
    on t.album_id = a.album_id
group by a.album_title
order by total_duration desc
limit 10

