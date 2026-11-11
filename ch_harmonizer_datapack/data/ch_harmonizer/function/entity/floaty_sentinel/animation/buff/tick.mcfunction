#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/animation/buff/tick
#||
#||    # function
#||        @ch_harmonizer:entity/floaty_sentinel/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_custom_entity.animation.tick 1
execute if score @s ch_custom_entity.animation.tick matches 0 run playsound ch_harmonizer:entity.harmonizer.buff.start.vocal hostile @a ~ ~ ~ 1 2
execute if score @s ch_custom_entity.animation.tick matches 0 run playsound ch_harmonizer:entity.harmonizer.buff.start.foley hostile @a ~ ~ ~ 1 2
$execute if score @s ch_custom_entity.animation.tick matches ..20 as @e[tag=ch_custom_entity.collision,tag=ch_floaty_sentinel.collision] if score @s ch_harm_eii.entity_id matches $(id) store result entity @s data."pos"."y" float 1 run data get entity @s Pos[1]
$execute if score @s ch_custom_entity.animation.tick matches ..20 as @e[tag=ch_custom_entity.collision,tag=ch_floaty_sentinel.collision] if score @s ch_harm_eii.entity_id matches $(id) run function ch_harmonizer:entity/floaty_sentinel/animation/buff/decide_pos_of_buff_absorb_dot with entity @s data."pos"
execute if score @s ch_custom_entity.animation.tick matches 30 run scoreboard players reset @s ch_harmonizer.amount
execute if score @s ch_custom_entity.animation.tick matches 30.. unless entity @n[tag=ch_harmonizer.sifters,distance=0.01..20] run function ch_harmonizer:entity/floaty_sentinel/animation/buff/end_play
execute if score @s ch_custom_entity.animation.tick matches 30.. unless entity @n[tag=ch_harmonizer.sifters,distance=0.01..20] run scoreboard players set @s ch_custom_entity.animation.tick 301
execute if score @s ch_custom_entity.animation.tick matches 30 run function ch_harmonizer:entity/floaty_sentinel/animation/buff/loop_play
execute if score @s ch_custom_entity.animation.tick matches 30 run function z_ch_harmonizer_model:floaty_sentinel/at_locator {"name":"head","command":"playsound ch_harmonizer:entity.harmonizer.buff.loop.start.vocal hostile @a ~ ~ ~ 1 2"}
execute if score @s ch_custom_entity.animation.tick matches 30 run function z_ch_harmonizer_model:floaty_sentinel/at_locator {"name":"head","command":"particle end_rod ~ ~ ~ 0.0 0.0 0.0 0.125 25"}
execute if score @s ch_custom_entity.animation.tick matches 50..300 run function z_ch_harmonizer_model:floaty_sentinel/at_locator {"name":"head","command":"particle end_rod ~ ~ ~ 0.0 0.0 0.0 0.025 1"}
execute if score @s ch_custom_entity.animation.tick matches 30..300 run function ch_harmonizer:entity/floaty_sentinel/animation/buff/buff_to_sifter/confirm with entity @s data
execute if score @s ch_custom_entity.animation.tick matches 30..300 as @n[tag=ch_harmonizer.sifters,distance=0.01..20] if entity @s[tag=ch_custom_entity.death,scores={ch_custom_entity.animation.tick=0}] as @n[tag=z_ch_harmonizer_model.floaty_sentinel.root] run function ch_harmonizer:entity/floaty_sentinel/animation/stun_in_buff/play
execute if score @s ch_custom_entity.animation.tick matches 301 run playsound ch_harmonizer:entity.harmonizer.buff.end hostile @a ~ ~ ~ 1 2
execute if score @s ch_custom_entity.animation.tick matches 301 run function ch_harmonizer:entity/floaty_sentinel/animation/buff/end_play
execute if score @s ch_custom_entity.animation.tick matches 301..419 run function z_ch_harmonizer_model:floaty_sentinel/at_locator {"name":"head","command":"particle end_rod ~ ~ ~ 0.0 0.0 0.0 0.05 1"}
execute if score @s ch_custom_entity.animation.tick matches 336 run function ch_harmonizer:entity/floaty_sentinel/animation/reset
