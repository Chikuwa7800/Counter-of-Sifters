#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/rotate
#||
#|| ------ End ------ ||#
execute unless entity @s[tag=!ch_harmonizer.root.animation.swipe,tag=!ch_harmonizer.root.animation.buff,tag=!ch_harmonizer.root.animation.stun,tag=!ch_harmonizer.root.animation.stun_in_buff,tag=!ch_custom_entity.death] run return fail
$execute facing entity @e[type=!#ch_harm_bullet_sample:cannot_hurt_entities,scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1,distance=..5] feet run rotate @s ~ 0
