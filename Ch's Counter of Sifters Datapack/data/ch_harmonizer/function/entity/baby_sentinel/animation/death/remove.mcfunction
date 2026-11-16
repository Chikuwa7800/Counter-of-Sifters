#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/baby_sentinel/animation/death/remove
#||
#||    # function
#||        @ch_harmonizer:entity/baby_sentinel/animation/death/tick
#||
#|| ------ End ------ ||#
particle poof ~ ~ ~ 0.125 0.125 0.125 0 10 force
execute on vehicle run function ch_harmonizer:kill_collision
$execute as @e[tag=ch_custom_entity.collision] if score @s ch_harm_eii.entity_id matches $(id) run function ch_harmonizer:kill_collision
$team remove ch_harmonizer.baby_sentinel.$(id)
function z_ch_harmonizer_model:baby_sentinel/remove/this