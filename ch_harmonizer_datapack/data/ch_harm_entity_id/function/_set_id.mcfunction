#|| --- CrossRefs --- ||#
#|| @ch_harm_entity_id:_set_id
#||
#||    # function
#||        @ch_custom_entity:entity/set_entity_id
#||        @ch_harmonizer:entity/baby_sentinel/behaivor/targeting
#||        @ch_harmonizer:entity/crested_sentinel/behaivor/targeting
#||        @ch_harmonizer:entity/floaty_sentinel/behaivor/targeting
#||        @ch_harmonizer:entity/groobler_sentinel/behaivor/targeting
#||        @ch_harmonizer:entity/harmonizer/behaivor/targeting
#||        @ch_harmonizer:entity/wild_sentinel/behaivor/targeting
#||        @ch_harm_entity_id:_set_id
#||
#||    # advancement
#||        @ch_harmonizer:join
#||
#|| ------ End ------ ||#
## 呼び出すときは必ずat @sも付けよう!!!

scoreboard players add $ch_harm_eii.id_counter ch_harm_eii.entity_id 1
execute as @e[tag=ch_harm_eii.has_entity_id] if score $ch_harm_eii.id_counter ch_harm_eii.entity_id = @s ch_harm_eii.entity_id as @n[tag=!ch_harm_eii.has_entity_id] run return run function ch_harm_entity_id:_set_id
scoreboard players operation @s ch_harm_eii.entity_id = $ch_harm_eii.id_counter ch_harm_eii.entity_id
tag @s add ch_harm_eii.has_entity_id
execute if score $ch_harm_eii.id_counter ch_harm_eii.entity_id matches 2147483646 run scoreboard players set $ch_harm_eii.id_counter ch_harm_eii.entity_id -2147483648
