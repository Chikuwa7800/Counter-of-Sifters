#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/crested_sentinel/rotate
#||
#||    # function
#||        @ch_harmonizer:entity/crested_sentinel/tick
#||
#|| ------ End ------ ||#
execute unless entity @s[tag=!ch_harmonizer.root.animation.range,tag=!ch_harmonizer.root.animation.escape,tag=!ch_custom_entity.death] run return fail
execute unless entity @s[tag=ch_harmonizer.root.has_target] on vehicle at @s rotated ~ 0 on passengers run return run rotate @s ~ 0
$execute unless entity @a[scores={eii.entity_id=$(targeting_id)},distance=..10] on vehicle at @s rotated ~ 0 on passengers run rotate @s ~ 0
$execute if entity @a[scores={eii.entity_id=$(targeting_id)},distance=..10] run function ch_harmonizer:entity/harmonizer/behaivor/set_axis_smooth with entity @s data
