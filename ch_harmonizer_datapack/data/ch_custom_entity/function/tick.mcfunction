#|| --- CrossRefs --- ||#
#|| @ch_custom_entity:tick
#||
#||    # tags/function
#||        @minecraft:tick
#||
#|| ------ End ------ ||#
execute as @e[tag=ch_custom_entity.root] at @s run function ch_custom_entity:entity/tick_check with entity @s data
