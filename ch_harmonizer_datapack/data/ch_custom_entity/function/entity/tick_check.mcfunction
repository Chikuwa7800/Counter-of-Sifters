#|| --- CrossRefs --- ||#
#|| @ch_custom_entity:entity/tick_check
#||
#||    # function
#||        @ch_custom_entity:tick
#||
#|| ------ End ------ ||#
$function $(tick) with entity @s data
$execute if entity @s[tag=!ch_custom_entity.death] run function ch_custom_entity:entity/behavior/$(behavior)/tick with entity @s data

$execute as @e[tag=ch_custom_entity.collision,tag=!z_ch_harmonizer_model.harmonizer.node.collision_body] if score @s ch_harm_eii.entity_id matches $(id) if score @s ch_harmonizer.burn matches 1.. as @n[tag=ch_custom_entity.root] unless data entity @s brightness run function ch_harmonizer:burning/play
$execute as @e[tag=ch_custom_entity.collision,tag=!z_ch_harmonizer_model.harmonizer.node.collision_body] if score @s ch_harm_eii.entity_id matches $(id) unless score @s ch_harmonizer.burn matches 1.. as @n[tag=ch_custom_entity.root] if data entity @s brightness run function ch_harmonizer:burning/end with entity @s data

execute if entity @s[tag=ch_custom_entity.death] run return fail
$execute as @e[tag=ch_custom_entity.collision] if score @s ch_harm_eii.entity_id matches $(id) run function ch_custom_entity:entity/health with entity @n[tag=ch_custom_entity.root] data
execute if score @s ch_custom_entity.health.now > @s ch_custom_entity.health.max run scoreboard players operation @s ch_custom_entity.health.now = @s ch_custom_entity.health.max
execute if score @s ch_custom_entity.health.now matches ..0 run function ch_custom_entity:entity/death with entity @s data