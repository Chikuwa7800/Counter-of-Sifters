#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/swipe/tick
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/tick
#||
#|| ------ End ------ ||#

scoreboard players add @s ch_custom_entity.animation.tick 1
execute if score @s ch_custom_entity.animation.tick matches 0 run playsound ch_harmonizer:entity.harmonizer.buff.start.foley hostile @a ~ ~ ~ 2 1
execute if score @s ch_custom_entity.animation.tick matches 6 run playsound ch_harmonizer:entity.harmonizer.swipe.prep.foley hostile @a ~ ~ ~ 2 1
execute if score @s ch_custom_entity.animation.tick matches 6 run playsound ch_harmonizer:entity.harmonizer.swipe.prep.vocal hostile @a ~ ~ ~ 2 1
execute if score @s ch_custom_entity.animation.tick matches 0 run playsound ch_harmonizer:entity.harmonizer.buff.start.foley hostile @a ~ ~ ~ 2 1
execute if score @s ch_custom_entity.animation.tick matches 5 run playsound ch_harmonizer:entity.harmonizer.move hostile @a ~ ~ ~ 2 0.25
$execute if score @s ch_custom_entity.animation.tick matches 5..26 facing entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1] feet run rotate @s ~ 0
execute if score @s ch_custom_entity.animation.tick matches 5..24 run function ch_harmonizer:entity/harmonizer/animation/swipe/movement {"block":-0.25,"sign":"-","sign_inversed":""}
execute if score @s ch_custom_entity.animation.tick matches 25..31 run function ch_harmonizer:entity/harmonizer/animation/swipe/movement {"block":-0.125,"sign":"-","sign_inversed":""}
$execute if score @s ch_custom_entity.animation.tick matches 37..41 unless entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1,distance=..3] run function ch_harmonizer:entity/harmonizer/animation/swipe/movement {"block":3,"sign":"","sign_inversed":"-"}
$execute if score @s ch_custom_entity.animation.tick matches 42 unless entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1,distance=..3] run function ch_harmonizer:entity/harmonizer/animation/swipe/movement {"block":2,"sign":"","sign_inversed":"-"}
$execute if score @s ch_custom_entity.animation.tick matches 43 unless entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1,distance=..3] run function ch_harmonizer:entity/harmonizer/animation/swipe/movement {"block":1,"sign":"","sign_inversed":"-"}
execute if score @s ch_custom_entity.animation.tick matches 39 run playsound ch_harmonizer:entity.harmonizer.buff.start.foley hostile @a ~ ~ ~ 2 1.25
execute if score @s ch_custom_entity.animation.tick matches 43 run playsound ch_harmonizer:entity.harmonizer.move hostile @a ~ ~ ~ 2 2
execute if score @s ch_custom_entity.animation.tick matches 39..48 run function z_ch_harmonizer_model:harmonizer/at_locator {"name":"left_tentacle","command":"particle dust{color:15138303,scale:2} ~ ~ ~ 0.5 0.5 0.5 0 10"}
execute if score @s ch_custom_entity.animation.tick matches 40..48 run function z_ch_harmonizer_model:harmonizer/at_locator {"name":"left_tentacle","command":"function ch_harmonizer:entity/harmonizer/animation/swipe/damage with entity @s data"}
execute if score @s ch_custom_entity.animation.tick matches 44 if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.Fire] positioned ~ ~1 ~ run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/fire/play with entity @s data
execute if score @s ch_custom_entity.animation.tick matches 44 if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.Ice] positioned ~ ~1 ~ run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/ice/play with entity @s data
execute if score @s ch_custom_entity.animation.tick matches 44 if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.Lightning] positioned ~ ~1 ~ run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/lightning/play with entity @s data
execute if score @s ch_custom_entity.animation.tick matches 44 if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.Poison] positioned ~ ~1 ~ run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/poison/play with entity @s data
execute if score @s ch_custom_entity.animation.tick matches 44 if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.Melee] positioned ~ ~1 ~ run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/melee/play with entity @s data
execute if score @s ch_custom_entity.animation.tick matches 40 run playsound ch_harmonizer:entity.harmonizer.swipe.foley hostile @a ~ ~ ~ 2 1
execute if score @s ch_custom_entity.animation.tick matches 40 run playsound ch_harmonizer:entity.harmonizer.swipe.vocal hostile @a ~ ~ ~ 2 1
execute if score @s ch_custom_entity.animation.tick matches 43..45 run function ch_harmonizer:entity/harmonizer/animation/swipe/movement {"block":0.5,"sign":"","sign_inversed":"-"}
execute if score @s ch_custom_entity.animation.tick matches 53 run playsound ch_harmonizer:entity.harmonizer.buff.start.foley hostile @a ~ ~ ~ 2 0.45
execute if score @s ch_custom_entity.animation.tick matches 97 run function ch_harmonizer:entity/harmonizer/animation/reset
