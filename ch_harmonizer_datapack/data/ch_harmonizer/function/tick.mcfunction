#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:tick
#||
#||    # tags/function
#||        @minecraft:tick
#||
#|| ------ End ------ ||#
#召喚
 # ティック増加
  execute unless score $ch_harmonizer.tick.day ch_harmonizer.amount matches 120000.. run scoreboard players add $ch_harmonizer.tick.day ch_harmonizer.amount 1
 # ティックが120000を超えた(100分経った)際に実行
  execute if score $ch_harmonizer.tick.day ch_harmonizer.amount matches 120000.. unless score $ch_harmonizer.tick.minutes ch_harmonizer.amount matches -2147483648..2147483647 at @r[gamemode=!spectator,gamemode=!creative] unless predicate ch_harmonizer:near_by_a_village run function ch_harmonizer:entity/harmonizer/about_spawn/set_position
  execute if score $ch_harmonizer.tick.day ch_harmonizer.amount matches 120000.. if score $ch_harmonizer.tick.minutes ch_harmonizer.amount matches -2147483648..2147483647 run scoreboard players add $ch_harmonizer.tick.minutes ch_harmonizer.amount 1
  execute if score $ch_harmonizer.tick.day ch_harmonizer.amount matches 120000.. if score $ch_harmonizer.tick.minutes ch_harmonizer.amount matches 12600 at @r[gamemode=!spectator,gamemode=!creative] unless predicate ch_harmonizer:near_by_a_village run function ch_harmonizer:try_summon

#title @a actionbar [{"text":"scratch: "},{score:{name:"@n[tag=z_ch_harmonizer_model.wild_sentinel.root]",objective:"ch_harmonizer.attack.cooldown.1"},color:"yellow"},{"text":" | bite right: "},{score:{name:"@n[tag=z_ch_harmonizer_model.wild_sentinel.root]",objective:"ch_harmonizer.attack.cooldown.2"},color:"yellow"},{"text":" | bite left: "},{score:{name:"@n[tag=z_ch_harmonizer_model.wild_sentinel.root]",objective:"ch_harmonizer.attack.cooldown.3"},color:"yellow"},{"text":" | backstep: "},{score:{name:"@n[tag=z_ch_harmonizer_model.wild_sentinel.root]",objective:"ch_harmonizer.attack.cooldown.4"},color:"yellow"}]
execute as @e[type=item_display,tag=ch_groobler_sentinel.glob_lob] at @s run function ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/glob_tick
#execute as @e[tag=test_bullet] at @s run function ch_harmonizer:test_bullet_tick with entity @s data
execute as @e[type=area_effect_cloud,tag=ch_groobler_sentinel.glob.area_effect] at @s run function ch_harmonizer:damage_of_glob_area with entity @s data

execute store result score $ch_harmonizer.number.sifters ch_harmonizer.amount if entity @e[tag=ch_harmonizer.sifters_without_harmonizer]

execute as @e[tag=ch_harmonizer.complex_particle] at @s run function ch_harmonizer:complex_particle/tick

execute as @a run function ch_harmonizer:player/check_class