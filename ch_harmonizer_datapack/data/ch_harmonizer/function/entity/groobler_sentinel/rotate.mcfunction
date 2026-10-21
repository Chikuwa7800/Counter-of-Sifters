#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/rotate
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/tick
#||
#|| ------ End ------ ||#
execute unless entity @s[tag=!ch_harmonizer.root.animation.glob_lob,tag=!ch_harmonizer.root.animation.strike,tag=!ch_custom_entity.death] run return fail
execute unless entity @s[tag=ch_harmonizer.root.has_target] on vehicle at @s rotated ~ 0 on passengers run return run rotate @s ~ 0
$execute unless entity @a[scores={eii.entity_id=$(targeting_id)},distance=..5] on vehicle at @s rotated ~ 0 on passengers run rotate @s ~ 0
$execute if entity @a[scores={eii.entity_id=$(targeting_id)},distance=..5] run function ch_harmonizer:entity/harmonizer/behaivor/set_axis_smooth with entity @s data
