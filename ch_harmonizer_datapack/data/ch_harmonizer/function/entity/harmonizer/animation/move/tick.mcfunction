#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/move/tick
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_custom_entity.animation.tick 1
execute if score @s[tag=!ch_harmonizer.root.near_to_target] ch_custom_entity.animation.tick matches 1 run playsound ch_harmonizer:entity.harmonizer.buff.start.foley hostile @a ~ ~ ~ 2 1
execute if score @s[tag=!ch_harmonizer.root.near_to_target] ch_custom_entity.animation.tick matches 32 run function ch_harmonizer:entity/harmonizer/animation/move/loop_play
$execute facing entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1] feet run rotate @s ~ 0
execute if entity @s[tag=!ch_harmonizer.root.near_to_target] run function ch_harmonizer:entity/harmonizer/animation/move/loop_sound
execute if entity @s[tag=!ch_harmonizer.root.near_to_target] run function ch_harmonizer:entity/harmonizer/animation/move/movement with entity @s data."move"
$execute positioned ~-5 ~ ~-5 if entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1,dx=10,dy=7,dz=10] if entity @s[tag=!ch_harmonizer.root.near_to_target] run function ch_harmonizer:entity/harmonizer/animation/move/end_play
$execute unless entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},predicate=ch_harmonizer:not_invulnerable,distance=..40] if entity @s[tag=!ch_harmonizer.root.near_to_target] run function ch_harmonizer:entity/harmonizer/animation/move/end_play_no_motion
execute if entity @s[tag=ch_harmonizer.root.near_to_target] if score @s ch_custom_entity.animation.tick matches 14 run function ch_harmonizer:entity/harmonizer/animation/move/end with entity @s data."move"