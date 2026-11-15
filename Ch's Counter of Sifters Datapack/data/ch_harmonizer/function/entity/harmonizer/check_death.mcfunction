#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/check_death
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/tick
#||
#|| ------ End ------ ||#
$execute unless entity @n[tag=z_ch_harmonizer_model.harmonizer.node.collision_head,scores={ch_harm_eii.entity_id=$(id)}] run return run function ch_harmonizer:entity/harmonizer/animation/death/play with entity @s data
$execute unless entity @n[tag=z_ch_harmonizer_model.harmonizer.node.collision_body,scores={ch_harm_eii.entity_id=$(id)}] run function ch_harmonizer:entity/harmonizer/animation/death/play with entity @s data