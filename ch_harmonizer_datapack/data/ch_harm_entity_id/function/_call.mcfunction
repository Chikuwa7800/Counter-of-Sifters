#|| --- CrossRefs --- ||#
#|| @ch_harm_entity_id:_call
#||
#||    # function
#||        @ch_harm_entity_id:_call
#||
#|| ------ End ------ ||#
 ## 呼び出すときは必ずat @sも付けよう!!!
 ## function ch_harm_entity_id:_call {"function":""}
summon marker ~ ~ ~ {Tags:["ch_harm_eii.entity_id_sub"]}
execute store result entity @n[tag=ch_harm_eii.entity_id_sub] data."entity_id" int 1 run scoreboard players get @s ch_harm_eii.entity_id

$function $(function) with entity @n[tag=ch_harm_eii.entity_id_sub] data
kill @n[tag=ch_harm_eii.entity_id_sub]
