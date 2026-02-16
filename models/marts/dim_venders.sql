with trips_unioned as (
    select * from {{ref('int_trips_unioned')}}
),

venders as (
    select 
        distinct vender_id,
        {{get_vender_names('vender_id')}} as vender_name
    from trips_unioned
)

select * from venders