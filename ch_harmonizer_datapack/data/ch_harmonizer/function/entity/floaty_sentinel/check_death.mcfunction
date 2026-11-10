#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/check_death
#||
#||    # function
#||        @ch_harmonizer:entity/floaty_sentinel/tick
#||
#|| ------ End ------ ||#
$execute unless entity @n[tag=ch_floaty_sentinel.collision,scores={ch_harm_eii.entity_id=$(id)}] run function ch_harmonizer:entity/floaty_sentinel/animation/death/play with entity @s data