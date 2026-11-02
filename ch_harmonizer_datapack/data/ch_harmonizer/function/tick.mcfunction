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
  execute if score $ch_harmonizer.tick.day ch_harmonizer.amount matches 120000.. unless score $ch_harmonizer.tick.minutes ch_harmonizer.amount matches -2147483648..2147483647 at @r[predicate=ch_harmonizer:not_invulnerable] unless predicate ch_harmonizer:near_by_a_village run function ch_harmonizer:entity/harmonizer/about_spawn/set_position
  execute if score $ch_harmonizer.tick.day ch_harmonizer.amount matches 120000.. if score $ch_harmonizer.tick.minutes ch_harmonizer.amount matches -2147483648..2147483647 run scoreboard players add $ch_harmonizer.tick.minutes ch_harmonizer.amount 1
  execute if score $ch_harmonizer.tick.day ch_harmonizer.amount matches 120000.. if score $ch_harmonizer.tick.minutes ch_harmonizer.amount matches 12600 at @r[predicate=ch_harmonizer:not_invulnerable] unless predicate ch_harmonizer:near_by_a_village run function ch_harmonizer:try_summon

execute as @e[type=item_display,tag=ch_groobler_sentinel.glob_lob] at @s run function ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/glob_tick

execute as @e[type=area_effect_cloud,tag=ch_groobler_sentinel.glob.area_effect] at @s run function ch_harmonizer:damage_of_glob_area with entity @s data

execute store result score $ch_harmonizer.number.sifters ch_harmonizer.amount if entity @e[tag=ch_harmonizer.sifters_without_harmonizer]
execute store result score $ch_harmonizer.number.players ch_harmonizer.amount if entity @a[predicate=ch_harmonizer:not_invulnerable]
execute if score $ch_harmonizer.number.players ch_harmonizer.amount matches ..0 run scoreboard players set $ch_harmonizer.number.players ch_harmonizer.amount 1

execute as @a[tag=ch_harmonizer.complex_particle.post_effect.blur.back] run function ch_harmonizer:complex_particle/blur/tick {"direction":"back"}
execute as @a[tag=ch_harmonizer.complex_particle.post_effect.blur.center] run function ch_harmonizer:complex_particle/blur/tick {"direction":"center"}
execute as @a[tag=ch_harmonizer.complex_particle.post_effect.blur.down_lg] run function ch_harmonizer:complex_particle/blur/tick {"direction":"down_lg"}
execute as @a[tag=ch_harmonizer.complex_particle.post_effect.blur.down_md] run function ch_harmonizer:complex_particle/blur/tick {"direction":"down_md"}
execute as @a[tag=ch_harmonizer.complex_particle.post_effect.blur.left_down_lg] run function ch_harmonizer:complex_particle/blur/tick {"direction":"left_down_lg"}
execute as @a[tag=ch_harmonizer.complex_particle.post_effect.blur.left_down_md] run function ch_harmonizer:complex_particle/blur/tick {"direction":"left_down_md"}
execute as @a[tag=ch_harmonizer.complex_particle.post_effect.blur.left_lg] run function ch_harmonizer:complex_particle/blur/tick {"direction":"left_lg"}
execute as @a[tag=ch_harmonizer.complex_particle.post_effect.blur.left_md] run function ch_harmonizer:complex_particle/blur/tick {"direction":"left_md"}
execute as @a[tag=ch_harmonizer.complex_particle.post_effect.blur.left_up_lg] run function ch_harmonizer:complex_particle/blur/tick {"direction":"left_up_lg"}
execute as @a[tag=ch_harmonizer.complex_particle.post_effect.blur.left_up_md] run function ch_harmonizer:complex_particle/blur/tick {"direction":"left_up_md"}
execute as @a[tag=ch_harmonizer.complex_particle.post_effect.blur.up_lg] run function ch_harmonizer:complex_particle/blur/tick {"direction":"up_lg"}
execute as @a[tag=ch_harmonizer.complex_particle.post_effect.blur.up_md] run function ch_harmonizer:complex_particle/blur/tick {"direction":"up_md"}
execute as @a[tag=ch_harmonizer.complex_particle.post_effect.blur.right_down_lg] run function ch_harmonizer:complex_particle/blur/tick {"direction":"right_down_lg"}
execute as @a[tag=ch_harmonizer.complex_particle.post_effect.blur.right_down_md] run function ch_harmonizer:complex_particle/blur/tick {"direction":"right_down_md"}
execute as @a[tag=ch_harmonizer.complex_particle.post_effect.blur.right_lg] run function ch_harmonizer:complex_particle/blur/tick {"direction":"right_lg"}
execute as @a[tag=ch_harmonizer.complex_particle.post_effect.blur.right_md] run function ch_harmonizer:complex_particle/blur/tick {"direction":"right_md"}
execute as @a[tag=ch_harmonizer.complex_particle.post_effect.blur.right_up_lg] run function ch_harmonizer:complex_particle/blur/tick {"direction":"right_up_lg"}
execute as @a[tag=ch_harmonizer.complex_particle.post_effect.blur.right_up_md] run function ch_harmonizer:complex_particle/blur/tick {"direction":"right_up_md"}

execute as @e[tag=ch_harmonizer.complex_particle] at @s run function ch_harmonizer:complex_particle/tick

execute as @a run function ch_harmonizer:player/check_class