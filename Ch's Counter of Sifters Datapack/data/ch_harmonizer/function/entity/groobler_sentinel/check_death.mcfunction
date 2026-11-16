#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/check_death
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/tick
#||
#|| ------ End ------ ||#
$execute unless entity @n[tag=ch_groobler_sentinel.collision,scores={ch_harm_eii.entity_id=$(id)}] run function ch_harmonizer:entity/groobler_sentinel/animation/death/play with entity @s data
$execute unless entity @n[tag=ch_groobler_sentinel.ai,scores={ch_harm_eii.entity_id=$(id)}] run function ch_harmonizer:entity/groobler_sentinel/animation/death/play with entity @s data