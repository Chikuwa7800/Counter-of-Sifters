#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/animation/strike/tick
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_custom_entity.animation.tick 1
$execute if score @s ch_custom_entity.animation.tick matches ..6 facing entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1] feet run rotate @s ~ 0
execute if score @s ch_custom_entity.animation.tick matches 10 run function z_ch_harmonizer_model:groobler_sentinel/at_locator {"name":"tongue","command":"function ch_harmonizer:entity/groobler_sentinel/animation/strike/damage with entity @s data"}
execute if score @s ch_custom_entity.animation.tick matches 10 run function z_ch_harmonizer_model:groobler_sentinel/at_locator {"name":"tongue2","command":"function ch_harmonizer:entity/groobler_sentinel/animation/strike/damage with entity @s data"}
execute if score @s ch_custom_entity.animation.tick matches 10 run playsound ch_harmonizer:entity.groobler_sentinel.strike.tongue hostile @a ~ ~ ~ 1 0.5
execute if score @s ch_custom_entity.animation.tick matches 10 run playsound ch_harmonizer:entity.groobler_sentinel.strike.spear_attack hostile @a ~ ~ ~ 1 1
execute if score @s ch_custom_entity.animation.tick matches 10 run playsound ch_harmonizer:entity.groobler_sentinel.strike.spear_hit hostile @a ~ ~ ~ 1 1
execute if score @s ch_custom_entity.animation.tick matches 26.. run scoreboard players set @s ch_harmonizer.attack.cooldown.2 50
execute if score @s ch_custom_entity.animation.tick matches 26.. run function ch_harmonizer:entity/groobler_sentinel/animation/end_attack
