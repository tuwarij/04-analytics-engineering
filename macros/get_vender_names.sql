{%  macro get_vender_names(vender_id) -%}
case
    when {{vender_id}} = 1 then 'Creative Moblie Technologies, LLC'
    when {{vender_id}} = 2 then 'VeriFone Inc.'
    when {{vender_id}} = 4 then 'Unknown Vender'
end
{%- endmacro %}