#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/animation/move/tick
#||
#||    # function
#||        @ch_harmonizer:entity/floaty_sentinel/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_custom_entity.animation.tick 1
$execute facing entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1] feet run rotate @s ~ 0
execute if entity @s[tag=!ch_harmonizer.root.near_to_target] run function ch_harmonizer:entity/floaty_sentinel/animation/move/movement with entity @s data."move"
$execute if entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1,distance=..1.25] run function ch_harmonizer:entity/floaty_sentinel/animation/move/end with entity @s data."move"
