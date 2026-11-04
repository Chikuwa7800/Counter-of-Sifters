#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/move/tick
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_custom_entity.animation.tick 1
execute if score @s[tag=!ch_harmonizer.root.near_to_owner] ch_custom_entity.animation.tick matches 1 run playsound ch_harmonizer:entity.harmonizer.buff.start.foley hostile @a ~ ~ ~ 2 1
execute if score @s[tag=!ch_harmonizer.root.near_to_owner] ch_custom_entity.animation.tick matches 32 run function ch_harmonizer:entity/harmonizer/animation/move_to_owner/loop_play
$execute facing entity @e[scores={eii.entity_id=$(tamed_by)},limit=1] feet run rotate @s ~ 0
execute if entity @s[tag=!ch_harmonizer.root.near_to_owner] run function ch_harmonizer:entity/harmonizer/animation/move_to_owner/loop_sound
execute if entity @s[tag=!ch_harmonizer.root.near_to_owner] run function ch_harmonizer:entity/harmonizer/animation/move_to_owner/movement with entity @s data."move_to_owner"
$execute if entity @e[scores={eii.entity_id=$(tamed_by)},limit=1,distance=..7] if entity @s[tag=!ch_harmonizer.root.near_to_owner] run function ch_harmonizer:entity/harmonizer/animation/move_to_owner/end_play
$execute unless entity @e[scores={eii.entity_id=$(tamed_by)},distance=..40] if entity @s[tag=!ch_harmonizer.root.near_to_owner] run function ch_harmonizer:entity/harmonizer/animation/move_to_owner/end_play
execute if entity @s[tag=ch_harmonizer.root.near_to_owner] if score @s ch_custom_entity.animation.tick matches 14 run function ch_harmonizer:entity/harmonizer/animation/move_to_owner/end
