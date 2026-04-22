select distinct album_title
  from {{ref('dim_album')}}
 where cd_year > 1
