#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/crested_sentinel/animation/death/remove
#||
#|| ------ End ------ ||#
particle poof ~ ~1 ~ 0.5 0.5 0.5 0 10 force
execute on vehicle run function ch_harmonizer:kill_collision
$execute as @e[tag=ch_custom_entity.collision] if score @s ch_harm_eii.entity_id matches $(id) run function ch_harmonizer:kill_collision
$team remove ch_harmonizer.crested_sentinel.$(id)
function z_ch_harmonizer_model:crested_sentinel/remove/this