#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/buff/tick
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_custom_entity.animation.tick 1
execute if score @s ch_custom_entity.animation.tick matches 0 run playsound ch_harmonizer:entity.harmonizer.buff.start.vocal hostile @a ~ ~ ~ 2 1
execute if score @s ch_custom_entity.animation.tick matches 0 run playsound ch_harmonizer:entity.harmonizer.buff.start.foley hostile @a ~ ~ ~ 2 1
$execute if score @s ch_custom_entity.animation.tick matches ..30 as @e[tag=ch_custom_entity.collision,tag=aj.global.node.collision_head] if score @s ch_harm_eii.entity_id matches $(id) store result entity @s data."pos"."y" float 1 run data get entity @s Pos[1]
$execute if score @s ch_custom_entity.animation.tick matches ..23 as @e[tag=ch_custom_entity.collision,tag=aj.global.node.collision_head] if score @s ch_harm_eii.entity_id matches $(id) run function ch_harmonizer:entity/harmonizer/animation/buff/decide_pos_of_buff_absorb with entity @s data."pos"
$execute if score @s ch_custom_entity.animation.tick matches ..30 as @e[tag=ch_custom_entity.collision,tag=aj.global.node.collision_head] if score @s ch_harm_eii.entity_id matches $(id) run function ch_harmonizer:entity/harmonizer/animation/buff/decide_pos_of_buff_absorb_dot with entity @s data."pos"
execute if score @s ch_custom_entity.animation.tick matches 43 run scoreboard players reset @s ch_harmonizer.amount
execute if score @s ch_custom_entity.animation.tick matches 43 run function ch_harmonizer:entity/harmonizer/animation/buff/loop_play
execute if score @s ch_custom_entity.animation.tick matches 43 run function z_ch_harmonizer_model:harmonizer/at_locator {"name":"mouse","command":"playsound ch_harmonizer:entity.harmonizer.buff.loop.start.vocal hostile @a ~ ~ ~ 3 1"}
execute if score @s ch_custom_entity.animation.tick matches 43..405 run function ch_harmonizer:entity/harmonizer/animation/buff/loop_sound
execute if score @s ch_custom_entity.animation.tick matches 43 run function z_ch_harmonizer_model:harmonizer/at_locator {"name":"mouse","command":"function ch_harmonizer:complex_particle/buff_start/play"}
execute if score @s ch_custom_entity.animation.tick matches 43..50 run function z_ch_harmonizer_model:harmonizer/at_locator {"name":"mouse","command":"function ch_harmonizer:entity/harmonizer/animation/buff/spike"}
execute if score @s ch_custom_entity.animation.tick matches 43 run function z_ch_harmonizer_model:harmonizer/at_locator {"name":"mouse","command":"particle end_rod ~ ~ ~ 0.0 0.0 0.0 0.5 100"}
execute if score @s ch_custom_entity.animation.tick matches 50..405 run function z_ch_harmonizer_model:harmonizer/at_locator {"name":"mouse","command":"particle end_rod ~ ~ ~ 0.0 0.0 0.0 0.25 1"}
execute if score @s ch_custom_entity.animation.tick matches 43..405 run function ch_harmonizer:entity/harmonizer/animation/buff/buff_to_sifter/confirm with entity @s data
execute if score @s ch_custom_entity.animation.tick matches 43..405 unless entity @s[tag=ch_harmonizer.root.has_owner] if entity @e[tag=ch_custom_entity.death,scores={ch_custom_entity.animation.tick=0},distance=..20] run function ch_harmonizer:entity/harmonizer/animation/stun_in_buff/play
execute if score @s ch_custom_entity.animation.tick matches 406 run playsound ch_harmonizer:entity.harmonizer.buff.end hostile @a ~ ~ ~ 2 1
execute if score @s ch_custom_entity.animation.tick matches 406 run function ch_harmonizer:entity/harmonizer/animation/buff/end_play
execute if score @s ch_custom_entity.animation.tick matches 43..405 unless entity @s[tag=ch_harmonizer.root.has_owner] unless entity @e[tag=ch_harmonizer.sifters_without_harmonizer,distance=..20] run function ch_harmonizer:entity/harmonizer/animation/buff/end_play
$execute if score @s ch_custom_entity.animation.tick matches 43..405 if entity @s[tag=ch_harmonizer.root.has_owner] unless entity @a[scores={ch_harm_eii.entity_id=$(tamed_by)},distance=..20] run function ch_harmonizer:entity/harmonizer/animation/buff/end_play
$execute if score @s ch_custom_entity.animation.tick matches 43..405 unless entity @s[tag=ch_harmonizer.root.has_owner] unless entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},predicate=ch_harmonizer:not_invulnerable,distance=..40] run function ch_harmonizer:entity/harmonizer/animation/buff/end_play
$execute if score @s ch_custom_entity.animation.tick matches 43..405 if entity @s[tag=ch_harmonizer.root.has_owner] unless entity @e[tag=ch_harmonizer.is_violence.$(id),distance=..40] run function ch_harmonizer:entity/harmonizer/animation/buff/end_play
execute if score @s ch_custom_entity.animation.tick matches 406..419 run function z_ch_harmonizer_model:harmonizer/at_locator {"name":"mouse","command":"particle end_rod ~ ~ ~ 0.0 0.0 0.0 0.125 1"}
execute if score @s ch_custom_entity.animation.tick matches 434 run function ch_harmonizer:entity/harmonizer/animation/reset
