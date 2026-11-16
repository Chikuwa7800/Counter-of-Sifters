#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/animation/death/remove
#||
#||    # function
#||        @ch_harmonizer:entity/floaty_sentinel/animation/death/tick
#||
#|| ------ End ------ ||#
execute positioned ^ ^ ^-0.5 run particle poof ~ ~1 ~ 0.25 0.5 0.25 0 30 force
$execute as @e[tag=ch_custom_entity.collision] if score @s ch_harm_eii.entity_id matches $(id) run function ch_harmonizer:kill_collision
function z_ch_harmonizer_model:floaty_sentinel/remove/this