#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/glob_blast
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/glob_tick
#||
#|| ------ End ------ ||#
particle minecraft:explosion ~ ~ ~ 0.75 0.75 0.75 0 10
particle minecraft:poof ~ ~ ~ 0 0 0 0.2 10
particle minecraft:wax_on ~ ~ ~ 1 1 1 0 20
particle minecraft:noxious_gas ~ ~ ~ 0 0 0 0.3 30
particle minecraft:noxious_gas ~ ~ ~ 0 0 0 0.1 20
particle minecraft:flash{color:-6656} ~ ~ ~ 0 0 0 0 1
playsound ch_harmonizer:entity.harmonizer.gravity_slam.ground hostile @a ~ ~ ~ 1 1.5
$execute positioned ~-1.5 ~-1.5 ~-1.5 as @e[type=!#ch_harm_bullet_sample:cannot_hurt_entities,tag=!ch_harmonizer.custom_ai,dx=3,dy=3,dz=3,tag=!ch_wild_sentinel.collision,tag=!ch_baby_sentinel.collision,tag=!ch_crested_sentinel.collision,tag=!ch_groobler_sentinel.collision,tag=!ch_floaty_sentinel.collision,tag=!ch_harmonizer.root.untamed] positioned ~1.5 ~0.5 ~1.5 run damage @s 3 ch_harmonizer:glob_explotion by @n[tag=ch_groobler_sentinel.glob_lob.on_ground,scores={ch_harm_eii.entity_id=$(owner)}] from @n[tag=ch_groobler_sentinel.collision,scores={ch_harm_eii.entity_id=$(owner)}]
$summon area_effect_cloud ~ ~ ~ {Duration:100,Radius:2,RadiusOnUse:0,DurationOnUse:0,ReapplicationDelay:0,custom_particle:{type:"entity_effect",color:[1,0.941,0,1]},potion_contents:{custom_effects:[{id:"slowness",duration:5,amplifier:2}]},Tags:["ch_groobler_sentinel.glob.area_effect"],data:{"owner":$(owner)}}
$execute as @n[tag=ch_groobler_sentinel.glob.area_effect] if predicate {"type":"entity_properties",entity:"this",predicate:{"minecraft:nbt":{"data":{"owner":$(owner)}}}} run scoreboard players set @s ch_harm_eii.entity_id $(owner)
execute on passengers run kill @s
kill @s
