#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/animation/swipe/tick
#||
#||    # function
#||        @ch_harmonizer:entity/floaty_sentinel/tick
#||
#|| ------ End ------ ||#

scoreboard players add @s ch_custom_entity.animation.tick 1
execute if score @s ch_custom_entity.animation.tick matches 0 run playsound ch_harmonizer:entity.harmonizer.buff.start.foley hostile @a ~ ~ ~ 1 2
execute if score @s ch_custom_entity.animation.tick matches 7 run playsound ch_harmonizer:entity.harmonizer.buff.start.foley hostile @a ~ ~ ~ 1 2
$execute if score @s ch_custom_entity.animation.tick matches 0..14 facing entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1] feet run rotate @s ~ 0
execute if score @s ch_custom_entity.animation.tick matches 30..38 run function z_ch_harmonizer_model:floaty_sentinel/at_locator {"name":"cirri","command":"particle dust{color:15138303,scale:1} ~ ~ ~ 0.5 0.5 0.5 0 5"}
execute if score @s ch_custom_entity.animation.tick matches 30..38 run function z_ch_harmonizer_model:floaty_sentinel/at_locator {"name":"cirri","command":"function ch_harmonizer:entity/floaty_sentinel/animation/swipe/damage with entity @s data"}
execute if score @s ch_custom_entity.animation.tick matches 30 run playsound ch_harmonizer:entity.harmonizer.swipe.foley hostile @a ~ ~ ~ 1 2
execute if score @s ch_custom_entity.animation.tick matches 40 run playsound ch_harmonizer:entity.harmonizer.buff.start.foley hostile @a ~ ~ ~ 1 0.45
execute if score @s ch_custom_entity.animation.tick matches 80 run function ch_harmonizer:entity/floaty_sentinel/animation/reset
