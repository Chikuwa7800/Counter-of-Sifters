#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:item/lift_wand/use
#||
#||    # function
#||        @ch_harmonizer:player_tick
#||
#|| ------ End ------ ||#
execute unless score @s ch_harmonizer.player.experience matches 160.. if predicate ch_harmonizer:has_lift_wand_ready run function ch_harmonizer:item/lift_wand/cannot_use/check
execute if score @s ch_harmonizer.player.experience matches 160.. if predicate ch_harmonizer:has_lift_wand_cannot_use run function ch_harmonizer:item/lift_wand/can_use/check
execute if score @s ch_harmonizer.player.cooldown_lift_wand matches 1.. if predicate ch_harmonizer:has_lift_wand_ready run function ch_harmonizer:item/lift_wand/cannot_use/check
execute unless score @s ch_harmonizer.player.cooldown_lift_wand matches 1.. if score @s ch_harmonizer.player.experience matches 160.. if predicate ch_harmonizer:has_lift_wand_cannot_use run function ch_harmonizer:item/lift_wand/can_use/check

execute if predicate {"type": "entity_properties",entity:"this",predicate:{"type_specific/player":{advancements:{"ch_harmonizer:use_lift_wand":false}}}} run function ch_harmonizer:item/lift_wand/reset
advancement revoke @s only ch_harmonizer:use_lift_wand
scoreboard players add @s ch_harmonizer.player.use_lift_wand 1
execute if score @s ch_harmonizer.player.use_lift_wand matches 2 run playsound ch_harmonizer:item.lift_wand.prep.first player @a ~ ~ ~ 3 1
execute if score @s ch_harmonizer.player.use_lift_wand matches 2..66 anchored feet positioned ^-0.3 ^ ^ positioned ~ ~2.25 ~ run particle portal ~ ~ ~ 0.0 0.0 0.0 1 2 force
execute if score @s ch_harmonizer.player.use_lift_wand matches 5..66 anchored feet positioned ^-0.3 ^ ^ positioned ~ ~2.25 ~ run particle ominous_spawning ~ ~ ~ 1.0 1.0 1.0 1 2 force
execute if score @s ch_harmonizer.player.use_lift_wand matches 10..66 anchored feet positioned ^-0.3 ^ ^ positioned ~ ~2.25 ~ run particle ominous_spawning ~ ~ ~ 0.0 0.0 0.0 5 2 force
execute if score @s ch_harmonizer.player.use_lift_wand matches 20..29 anchored feet positioned ^-0.3 ^ ^ positioned ~ ~2.25 ~ run particle dust{color:16777215,scale:1} ~ ~ ~ 0.25 0.25 0.25 5 2 force
execute if score @s ch_harmonizer.player.use_lift_wand matches 28 run playsound ch_harmonizer:item.lift_wand.prep.second player @a ~ ~ ~ 3 1
execute if score @s ch_harmonizer.player.use_lift_wand matches 26..43 anchored feet positioned ^-0.3 ^ ^ positioned ~ ~3.5 ~ run function ch_harmonizer:complex_particle/lift_absorb/play {"distance":4,"color":12189695}
execute if score @s ch_harmonizer.player.use_lift_wand matches 28..43 anchored feet positioned ^-0.3 ^ ^ positioned ~ ~3.25 ~ run function ch_harmonizer:complex_particle/lift_absorb/play {"distance":3,"color":12189695}
execute if score @s ch_harmonizer.player.use_lift_wand matches 32..43 anchored feet positioned ^-0.3 ^ ^ positioned ~ ~2.75 ~ run function ch_harmonizer:complex_particle/lift_absorb/play {"distance":2,"color":7985385}
execute if score @s ch_harmonizer.player.use_lift_wand matches 38..43 anchored feet positioned ^-0.3 ^ ^ positioned ~ ~2.25 ~ run function ch_harmonizer:complex_particle/lift_absorb/play {"distance":1,"color":1655668}
execute if score @s ch_harmonizer.player.use_lift_wand matches 30..66 anchored feet positioned ^-0.3 ^ ^ positioned ~ ~2.25 ~ run particle dust{color:16767963,scale:1} ~ ~ ~ 0.25 0.25 0.25 5 2 force
execute if score @s ch_harmonizer.player.use_lift_wand matches 30..66 anchored feet positioned ^-0.3 ^ ^ positioned ~ ~2.25 ~ run particle dust{color:16776155,scale:1} ~ ~ ~ 0.25 0.25 0.25 5 2 force
execute if score @s ch_harmonizer.player.use_lift_wand matches 30..66 anchored feet positioned ^-0.3 ^ ^ positioned ~ ~2.25 ~ run particle dust{color:14417885,scale:1} ~ ~ ~ 0.25 0.25 0.25 5 2 force
execute if score @s ch_harmonizer.player.use_lift_wand matches 30..66 anchored feet positioned ^-0.3 ^ ^ positioned ~ ~2.25 ~ run particle dust{color:14417663,scale:1} ~ ~ ~ 0.25 0.25 0.25 5 2 force
execute if score @s ch_harmonizer.player.use_lift_wand matches 30..66 anchored feet positioned ^-0.3 ^ ^ positioned ~ ~2.25 ~ run particle dust{color:14409215,scale:1} ~ ~ ~ 0.25 0.25 0.25 5 2 force
execute if score @s ch_harmonizer.player.use_lift_wand matches 30..66 anchored feet positioned ^-0.3 ^ ^ positioned ~ ~2.25 ~ run particle dust{color:16505855,scale:1} ~ ~ ~ 0.25 0.25 0.25 5 2 force
execute if score @s ch_harmonizer.player.use_lift_wand matches 45..50 anchored feet positioned ^-0.3 ^ ^ positioned ~ ~2.25 ~ run particle flash{"color":-3866633} ~ ~ ~ 0.5 0.5 0.5 0 1 force
execute if score @s ch_harmonizer.player.use_lift_wand matches 51..55 anchored feet positioned ^-0.3 ^ ^ positioned ~ ~2.25 ~ run particle flash{"color":-3866633} ~ ~ ~ 0.25 0.25 0.25 0 1 force
execute if score @s ch_harmonizer.player.use_lift_wand matches 56..61 anchored feet positioned ^-0.3 ^ ^ positioned ~ ~2.25 ~ run particle flash{"color":-3866633} ~ ~ ~ 0.125 0.125 0.125 0 1 force
execute if score @s ch_harmonizer.player.use_lift_wand matches 62..66 anchored feet positioned ^-0.3 ^ ^ positioned ~ ~2.25 ~ run particle flash{"color":-3866633} ~ ~ ~ 0.0 0.0 0.0 0 1 force
execute if score @s ch_harmonizer.player.use_lift_wand matches 66 run function ch_harmonizer:item/lift_wand/used