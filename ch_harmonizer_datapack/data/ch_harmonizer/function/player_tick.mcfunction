#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:player_tick
#||
#||    # function
#||        @ch_harmonizer:tick
#||
#|| ------ End ------ ||#
execute if entity @s[tag=ch_harmonizer.complex_particle.post_effect.blur] run function ch_harmonizer:complex_particle/blur/tick
execute if entity @s[tag=ch_harmonizer.complex_particle.post_effect.camera_shake] run function ch_harmonizer:complex_particle/camera_shake/tick
function ch_harmonizer:player/check_class
execute on attacker run tag @s add ch_harmonizer.is_violence
execute if score @s ch_harmonizer.player.cooldown_lift_wand matches 1.. run scoreboard players remove @s ch_harmonizer.player.cooldown_lift_wand 1
execute store result score @s ch_harmonizer.player.experience.point run experience query @s points
execute store result score @s ch_harmonizer.player.experience.level run experience query @s points
execute if score @s ch_harmonizer.player.experience.level matches ..16 store result score @s ch_harmonizer.player.experience run compute entity @s integer {type:"add",inputs:[{type:"pow",base:{"type":"score",score:"ch_harmonizer.player.experience.level",target:"this"},exponent:2},{type:"mul",inputs:[6,{"type":"score",score:"ch_harmonizer.player.experience.level",target:"this"}]}]}
execute if score @s ch_harmonizer.player.experience.level matches 17..31 store result score @s ch_harmonizer.player.experience run compute entity @s integer {type:"sub",left:{type:"from_float",input:{type:"mul",inputs:[2.5,{type:"from_int",input:{type:"pow",base:{"type":"score",score:"ch_harmonizer.player.experience.level",target:"this"},exponent:2}}]}},right:{type:"add",inputs:[{type:"from_float",input:{type:"mul",inputs:[40.5,{type:"from_int",input:{"type":"score",score:"ch_harmonizer.player.experience.level",target:"this"}}]}},360]}}
execute if score @s ch_harmonizer.player.experience.level matches 32.. store result score @s ch_harmonizer.player.experience run compute entity @s integer {type:"sub",left:{type:"from_float",input:{type:"mul",inputs:[4.5,{type:"from_int",input:{type:"pow",base:{"type":"score",score:"ch_harmonizer.player.experience.level",target:"this"},exponent:2}}]}},right:{type:"add",inputs:[{type:"from_float",input:{type:"mul",inputs:[162.5,{type:"from_int",input:{"type":"score",score:"ch_harmonizer.player.experience.level",target:"this"}}]}},2220]}}
execute if predicate ch_harmonizer:has_lift_wand run function ch_harmonizer:item/lift_wand/use
execute unless entity @s[tag=ch_harmonizer.harmonizer_cannot_spawn] if entity @n[type=item_display,tag=ch_harmonizer.soul_protector,distance=..32] run tag @s add ch_harmonizer.harmonizer_cannot_spawn
execute if entity @s[tag=ch_harmonizer.harmonizer_cannot_spawn] unless entity @n[type=item_display,tag=ch_harmonizer.soul_protector,distance=..32] run tag @s remove ch_harmonizer.harmonizer_cannot_spawn