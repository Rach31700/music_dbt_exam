select g.genre_name,
       avg(f.bytes) as avg_bytes
  from {{ref('fac_track_playlist')}} f
  join {{ref('dim_track')}} t
    on t.track_id = f.track_id
  join {{ref('dim_genre')}} g
    on g.genre_id = t.genre_id
group by g.genre_name
