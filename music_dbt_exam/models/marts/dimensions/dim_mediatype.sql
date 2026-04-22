{{config(materialized='table', tags=['star_schema'])}}
select mediatypeid as mediatype_id,
       name as mediatype_name
  from {{source('music', 'MEDIATYPE')}}
