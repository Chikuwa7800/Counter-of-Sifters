#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/rotate
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/tick
#||
#|| ------ End ------ ||#
execute unless entity @s[tag=!ch_harmonizer.root.animation.swipe,tag=!ch_harmonizer.root.animation.buff,tag=!ch_harmonizer.root.animation.stun,tag=!ch_harmonizer.root.animation.stun_in_buff,tag=!ch_custom_entity.death] run return fail
$execute if entity @a[scores={eii.entity_id=$(targeting_id)},distance=..5] facing entity @a[scores={eii.entity_id=$(targeting_id)},limit=1] feet run rotate @s ~ 0
