execute if score @s ch_harmonizer.player.cooldown_lift_wand matches 1.. if predicate ch_harmonizer:has_lift_wand run function ch_harmonizer:item/lift_wand/cannot_use/check

execute if predicate {"type": "entity_properties",entity:"this",predicate:{"type_specific/player":{advancements:{"ch_harmonizer:use_lift_wand":false}}}} run function ch_harmonizer:item/lift_wand/reset
advancement revoke @s only ch_harmonizer:use_lift_wand
scoreboard players add @s ch_harmonizer.player.use_lift_wand 1
execute if score @s ch_harmonizer.player.use_lift_wand matches 2 run playsound ch_harmonizer:item.lift_wand.prep.first player @a ~ ~ ~ 2 1
execute if score @s ch_harmonizer.player.use_lift_wand matches 2..66 anchored feet positioned ^0.75 ^ ^ positioned ~ ~2.25 ~ run particle portal ~ ~ ~ 0.0 0.0 0.0 1 2 force
execute if score @s ch_harmonizer.player.use_lift_wand matches 5..66 anchored feet positioned ^0.75 ^ ^ positioned ~ ~2.25 ~ run particle ominous_spawning ~ ~ ~ 1.0 1.0 1.0 1 2 force
execute if score @s ch_harmonizer.player.use_lift_wand matches 10..66 anchored feet positioned ^0.75 ^ ^ positioned ~ ~2.25 ~ run particle ominous_spawning ~ ~ ~ 1.0 1.0 1.0 1 2 force
execute if score @s ch_harmonizer.player.use_lift_wand matches 28 run playsound ch_harmonizer:item.lift_wand.prep.second player @a ~ ~ ~ 2 1
execute if score @s ch_harmonizer.player.use_lift_wand matches 28..66 anchored feet positioned ^0.75 ^ ^ positioned ~ ~2.25 ~ run particle flash{"color":-14828120} ~ ~ ~ 1.0 1.0 1.0 1 2 force
execute if score @s ch_harmonizer.player.use_lift_wand matches 66 run function ch_harmonizer:item/lift_wand/used