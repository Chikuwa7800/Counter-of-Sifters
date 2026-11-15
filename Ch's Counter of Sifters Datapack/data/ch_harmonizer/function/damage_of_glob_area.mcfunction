#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:damage_of_glob_area
#||
#||    # function
#||        @ch_harmonizer:tick
#||
#|| ------ End ------ ||#
$execute if entity @n[tag=ch_groobler_sentinel.collision,scores={ch_harm_eii.entity_id=$(owner)}] positioned ~-1.5 ~-0.5 ~-1.5 as @e[type=!#ch_harm_bullet_sample:cannot_hurt_entities,tag=!ch_wild_sentinel.collision,tag=!ch_baby_sentinel.collision,tag=!ch_crested_sentinel.collision,tag=!ch_groobler_sentinel.collision,tag=!ch_floaty_sentinel.collision,tag=!ch_harmonizer.root.untamed,tag=!ch_harmonizer.custom_ai,dx=3,dy=0,dz=3] run return run damage @s 1 ch_harmonizer:glob_floor by @n[tag=ch_groobler_sentinel.glob.area_effect,scores={ch_harm_eii.entity_id=$(owner)}] from @n[tag=ch_groobler_sentinel.collision,scores={ch_harm_eii.entity_id=$(owner)}]
$execute unless entity @n[tag=ch_groobler_sentinel.collision,scores={ch_harm_eii.entity_id=$(owner)}] positioned ~-1.5 ~-0.5 ~-1.5 as @e[type=!#ch_harm_bullet_sample:cannot_hurt_entities,tag=!ch_wild_sentinel.collision,tag=!ch_baby_sentinel.collision,tag=!ch_crested_sentinel.collision,tag=!ch_groobler_sentinel.collision,tag=!ch_floaty_sentinel.collision,tag=!ch_harmonizer.root.untamed,tag=!ch_harmonizer.custom_ai,dx=3,dy=0,dz=3] run damage @s 1 ch_harmonizer:glob_floor by @n[tag=ch_groobler_sentinel.glob.area_effect,scores={ch_harm_eii.entity_id=$(owner)}]
