#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/roar/tick
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_custom_entity.animation.tick 1
$execute facing entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1] feet run rotate @s ~ 0
execute if score @s ch_custom_entity.animation.tick matches 10 run function z_ch_harmonizer_model:harmonizer/at_locator {"name":"mouse","command":"playsound ch_harmonizer:entity.harmonizer.roar hostile @a ~ ~ ~ 4 1"}
execute if score @s ch_custom_entity.animation.tick matches 10 as @a[distance=..30] run function ch_harmonizer:complex_particle/blur/play
$execute if score @s ch_custom_entity.animation.tick matches 10 if entity @s[tag=ch_harmonizer.root.has_owner] as @e[distance=..30,type=!#ch_harm_bullet_sample:cannot_hurt_entities,tag=!ch_harmonizer.is_tamed,tag=ch_harmonizer.is_violence.$(id)] unless score @s ch_harm_eii.entity_id matches $(tamed_by) unless score @s ch_harm_eii.entity_id matches $(id) run function ch_harmonizer:entity/harmonizer/animation/roar/weaken
execute if score @s ch_custom_entity.animation.tick matches 11 positioned ~ ~0.25 ~ rotated 0 0 run function ch_harmonizer:entity/harmonizer/animation/roar/circle_first {"particle":"dragon_breath"}
execute if score @s ch_custom_entity.animation.tick matches 11 positioned ~ ~0.5 ~ rotated 0 0 run function ch_harmonizer:entity/harmonizer/animation/roar/circle_first {"particle":"dragon_breath"}
execute if score @s ch_custom_entity.animation.tick matches 11 positioned ~ ~0.75 ~ rotated 0 0 run function ch_harmonizer:entity/harmonizer/animation/roar/circle_first {"particle":"dragon_breath"}
execute if score @s ch_custom_entity.animation.tick matches 11 positioned ~ ~1 ~ rotated 0 0 run function ch_harmonizer:entity/harmonizer/animation/roar/circle_first {"particle":"dragon_breath"}
execute if score @s ch_custom_entity.animation.tick matches 11 positioned ~ ~1.25 ~ rotated 0 0 run function ch_harmonizer:entity/harmonizer/animation/roar/circle_first {"particle":"dragon_breath"}
execute if score @s ch_custom_entity.animation.tick matches 11 positioned ~ ~0.5 ~ rotated 4 0 run function ch_harmonizer:entity/harmonizer/animation/roar/circle {"particle":"end_rod"}
execute if score @s ch_custom_entity.animation.tick matches 12 positioned ~ ~0.5 ~ rotated 1 0 run function ch_harmonizer:entity/harmonizer/animation/roar/circle {"particle":"end_rod"}
execute if score @s ch_custom_entity.animation.tick matches 13 positioned ~ ~0.5 ~ rotated 3 0 run function ch_harmonizer:entity/harmonizer/animation/roar/circle {"particle":"end_rod"}
execute if score @s ch_custom_entity.animation.tick matches 14 positioned ~ ~0.5 ~ rotated 5 0 run function ch_harmonizer:entity/harmonizer/animation/roar/circle {"particle":"end_rod"}
execute if score @s ch_custom_entity.animation.tick matches 15 positioned ~ ~0.5 ~ rotated 2 0 run function ch_harmonizer:entity/harmonizer/animation/roar/circle {"particle":"end_rod"}
execute if score @s ch_custom_entity.animation.tick matches 10..35 run function z_ch_harmonizer_model:harmonizer/at_locator {"name":"mouse","command":"function ch_harmonizer:complex_particle/cry/play"}
execute if score @s ch_custom_entity.animation.tick matches 55 unless entity @s[tag=ch_harmonizer.root.has_owner] run function ch_harmonizer:entity/harmonizer/animation/roar/summon
execute if score @s ch_custom_entity.animation.tick matches 60 run function ch_harmonizer:entity/harmonizer/animation/reset