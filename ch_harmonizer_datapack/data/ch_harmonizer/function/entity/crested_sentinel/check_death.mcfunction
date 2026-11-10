#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/crested_sentinel/check_death
#||
#||    # function
#||        @ch_harmonizer:entity/crested_sentinel/tick
#||
#|| ------ End ------ ||#
$execute unless entity @n[tag=ch_crested_sentinel.collision,scores={ch_harm_eii.entity_id=$(id)}] run function ch_harmonizer:entity/crested_sentinel/animation/death/play with entity @s data
$execute unless entity @n[tag=ch_crested_sentinel.ai,scores={ch_harm_eii.entity_id=$(id)}] run function ch_harmonizer:entity/crested_sentinel/animation/death/play with entity @s data