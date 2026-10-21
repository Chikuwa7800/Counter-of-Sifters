#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:tick
#||
#||    # tags/function
#||        @minecraft:tick
#||
#|| ------ End ------ ||#

#title @a actionbar [{"text":"scratch: "},{score:{name:"@n[tag=z_ch_harmonizer_model.wild_sentinel.root]",objective:"ch_harmonizer.attack.cooldown.1"},color:"yellow"},{"text":" | bite right: "},{score:{name:"@n[tag=z_ch_harmonizer_model.wild_sentinel.root]",objective:"ch_harmonizer.attack.cooldown.2"},color:"yellow"},{"text":" | bite left: "},{score:{name:"@n[tag=z_ch_harmonizer_model.wild_sentinel.root]",objective:"ch_harmonizer.attack.cooldown.3"},color:"yellow"},{"text":" | backstep: "},{score:{name:"@n[tag=z_ch_harmonizer_model.wild_sentinel.root]",objective:"ch_harmonizer.attack.cooldown.4"},color:"yellow"}]
execute as @e[type=item_display,tag=ch_groobler_sentinel.glob_lob] at @s run function ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/glob_tick
#execute as @e[tag=test_bullet] at @s run function ch_harmonizer:test_bullet_tick with entity @s data
execute as @e[type=area_effect_cloud,tag=ch_groobler_sentinel.glob.area_effect] at @s positioned ~-1.5 ~-0.5 ~-1.5 as @e[type=!#bullet_sample:cannot_hurt_entities,tag=!ch_sentinels.collision,tag=!ch_harmonizer.custom_ai,dx=3,dy=0,dz=3] run damage @s 1 ch_harmonizer:glob_floor

execute store result score $ch_harmonizer.number.sifters ch_harmonizer.amount if entity @e[tag=ch_harmonizer.sifters_without_harmonizer]

execute as @e[tag=ch_harmonizer.complex_particle] at @s run function ch_harmonizer:complex_particle/tick