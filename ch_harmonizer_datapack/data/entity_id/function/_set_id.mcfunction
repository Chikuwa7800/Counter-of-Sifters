#|| --- CrossRefs --- ||#
#|| @entity_id:_set_id
#||
#||    # function
#||        @ch_custom_entity:entity/set_entity_id
#||        @ch_harmonizer:entity/baby_sentinel/behaivor/targeting
#||        @ch_harmonizer:entity/crested_sentinel/behaivor/targeting
#||        @ch_harmonizer:entity/floaty_sentinel/behaivor/targeting
#||        @ch_harmonizer:entity/groobler_sentinel/behaivor/targeting
#||        @ch_harmonizer:entity/harmonizer/behaivor/targeting
#||        @ch_harmonizer:entity/wild_sentinel/behaivor/targeting
#||        @entity_id:_set_id
#||
#||    # advancement
#||        @ch_harmonizer:join
#||
#|| ------ End ------ ||#
## 呼び出すときは必ずat @sも付けよう!!!
scoreboard players add $eii.id_counter eii.entity_id 1
execute as @e if score $eii.id_counter eii.entity_id = @s eii.entity_id as @n run return run function entity_id:_set_id
scoreboard players operation @s eii.entity_id = $eii.id_counter eii.entity_id
tag @s add eii.has_entity_id
execute if score $eii.id_counter eii.entity_id matches 2147483646 run scoreboard players set $eii.id_counter eii.entity_id -2147483648
