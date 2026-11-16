#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/crested_sentinel/animation/range/tick
#||
#||    # function
#||        @ch_harmonizer:entity/crested_sentinel/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_custom_entity.animation.tick 1
$execute if score @s ch_custom_entity.animation.tick matches 0 facing entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1] feet run rotate @s ~ 0
execute if score @s ch_custom_entity.animation.tick matches 17 run playsound minecraft:entity.horse.step hostile @a ~ ~ ~ 1 1
execute if score @s ch_custom_entity.animation.tick matches 23 run function z_ch_harmonizer_model:crested_sentinel/at_locator {"name":"throun","command":"function ch_harmonizer:entity/crested_sentinel/animation/range/summon_throun_1 with entity @s data"}
execute if score @s ch_custom_entity.animation.tick matches 26 run function z_ch_harmonizer_model:crested_sentinel/at_locator {"name":"throun","command":"function ch_harmonizer:entity/crested_sentinel/animation/range/summon_throun_2 with entity @s data"}
execute if score @s ch_custom_entity.animation.tick matches 29 run function z_ch_harmonizer_model:crested_sentinel/at_locator {"name":"throun","command":"function ch_harmonizer:entity/crested_sentinel/animation/range/summon_throun_3 with entity @s data"}
execute if score @s ch_custom_entity.animation.tick matches 32 run function z_ch_harmonizer_model:crested_sentinel/at_locator {"name":"throun","command":"function ch_harmonizer:entity/crested_sentinel/animation/range/summon_throun_4 with entity @s data"}
execute if score @s ch_custom_entity.animation.tick matches 35 run function z_ch_harmonizer_model:crested_sentinel/at_locator {"name":"throun","command":"function ch_harmonizer:entity/crested_sentinel/animation/range/summon_throun_5 with entity @s data"}
execute if score @s ch_custom_entity.animation.tick matches 38 run function z_ch_harmonizer_model:crested_sentinel/at_locator {"name":"throun","command":"function ch_harmonizer:entity/crested_sentinel/animation/range/summon_throun_6 with entity @s data"}
execute if score @s ch_custom_entity.animation.tick matches 60.. run scoreboard players set @s ch_harmonizer.attack.cooldown.1 100
execute if score @s ch_custom_entity.animation.tick matches 60.. run function ch_harmonizer:entity/crested_sentinel/animation/end_attack
