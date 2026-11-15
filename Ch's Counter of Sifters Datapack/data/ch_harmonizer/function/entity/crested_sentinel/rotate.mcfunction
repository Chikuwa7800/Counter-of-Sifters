#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/crested_sentinel/rotate
#||
#||    # function
#||        @ch_harmonizer:entity/crested_sentinel/tick
#||
#|| ------ End ------ ||#
execute unless entity @s[tag=!ch_harmonizer.root.animation.range,tag=!ch_harmonizer.root.animation.escape,tag=!ch_custom_entity.death] run return fail
execute unless entity @s[tag=ch_harmonizer.root.has_target] on vehicle at @s rotated ~ 0 on passengers run return run rotate @s ~ 0
$execute unless entity @e[type=!#ch_harm_bullet_sample:cannot_hurt_entities,scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1,distance=..5] on vehicle at @s rotated ~ 0 on passengers run return run rotate @s ~ 0
$execute facing entity @e[type=!#ch_harm_bullet_sample:cannot_hurt_entities,scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1,distance=..5] feet run rotate @s ~ 0