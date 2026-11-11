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
  execute if score $ch_harmonizer.tick.day ch_harmonizer.amount matches 120000.. unless score $ch_harmonizer.tick.minutes ch_harmonizer.amount matches -2147483648..2147483647 at @r unless predicate ch_harmonizer:near_by_a_village run function ch_harmonizer:entity/harmonizer/about_spawn/set_position
  execute if score $ch_harmonizer.tick.day ch_harmonizer.amount matches 120000.. if score $ch_harmonizer.tick.minutes ch_harmonizer.amount matches -2147483648..2147483647 run scoreboard players add $ch_harmonizer.tick.minutes ch_harmonizer.amount 1
  execute if score $ch_harmonizer.tick.day ch_harmonizer.amount matches 120000.. if score $ch_harmonizer.tick.minutes ch_harmonizer.amount matches 12600.. at @r unless predicate ch_harmonizer:near_by_a_village run function ch_harmonizer:try_summon

execute as @e[type=item_display,tag=ch_groobler_sentinel.glob_lob] at @s run function ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/glob_tick

execute as @e[type=area_effect_cloud,tag=ch_groobler_sentinel.glob.area_effect] at @s run function ch_harmonizer:damage_of_glob_area with entity @s data

execute store result score $ch_harmonizer.number.sifters ch_harmonizer.amount if entity @e[tag=ch_harmonizer.sifters_without_harmonizer]
execute store result score $ch_harmonizer.number.players ch_harmonizer.amount if entity @a[predicate=ch_harmonizer:not_invulnerable]
execute store result score $ch_harmonizer.number.hostile_harmonziers ch_harmonizer.amount if entity @e[tag=z_ch_harmonizer_model.harmonizer.root,tag=!ch_harmonizer.root.has_owner]
execute store result score $ch_harmonizer.gamerule.spawn_mobs ch_harmonizer.amount run gamerule spawn_mobs
execute store result score $ch_harmonizer.gamerule.spawn_monsters ch_harmonizer.amount run gamerule spawn_monsters
execute store result score $ch_harmonizer.gamerule.pvp ch_harmonizer.amount run gamerule pvp
execute store result score $ch_harmonizer.difficulty ch_harmonizer.amount run difficulty
execute if score $ch_harmonizer.number.players ch_harmonizer.amount matches ..0 run scoreboard players set $ch_harmonizer.number.players ch_harmonizer.amount 1

execute as @e[type=#ch_harmonizer:displays,tag=ch_harmonizer.complex_particle] at @s run function ch_harmonizer:complex_particle/tick

execute as @e[type=item,predicate=ch_harmonizer:is_echo_shard,tag=!ch_harmonizer.defined_echo_shard] run function ch_harmonizer:echo_shard

execute as @a at @s run function ch_harmonizer:player_tick

execute as @e[type=#ch_harmonizer:can_be_tamed,tag=!ch_harmonizer.is_tamed] run function ch_harmonizer:tamed_mobs

execute as @e[type=armor_stand,tag=ch_harmonizer.soul_protector.armor_stand] at @s rotated 0 0 run function ch_harmonizer:block/soul_protector/place

execute as @e[type=item_display,tag=ch_harmonizer.soul_protector] at @s run function ch_harmonizer:block/soul_protector/tick

execute as @e[tag=ch_custom_entity.collision] store result score @s ch_harmonizer.burn run data get entity @s Fire