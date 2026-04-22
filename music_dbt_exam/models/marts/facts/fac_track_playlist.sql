{{config(materialized='table', tags=['star_shema'])}}
select dt.track_id,
       dp.playlist_id,
       t.milliseconds,
       t.bytes,
       t.unitprice as unit_price
from {{source('music', 'TRACK')}} t
join {{ref('dim_track')}} dt
  on dt.track_id = t.trackid
join {{source('music', 'PLAYLISTTRACK')}} pt
  on pt.trackid = t.trackid
join {{ref('dim_playlist')}} dp
  on dp.playlist_id = pt.playlistid
