#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:check_experience
#||
#||    # function
#||        @ch_harmonizer:player_tick
#||
#|| ------ End ------ ||#
execute store result score @s ch_harmonizer.player.experience.point run experience query @s points
execute store result score @s ch_harmonizer.player.experience.level run experience query @s points
execute if score @s ch_harmonizer.player.experience.level matches ..16 store result score @s ch_harmonizer.player.experience run compute entity @s integer {type:"add",inputs:[{type:"pow",base:{"type":"score",score:"ch_harmonizer.player.experience.level",target:"this"},exponent:2},{type:"mul",inputs:[6,{"type":"score",score:"ch_harmonizer.player.experience.level",target:"this"}]}]}
execute if score @s ch_harmonizer.player.experience.level matches 17..31 store result score @s ch_harmonizer.player.experience run compute entity @s integer {type:"sub",left:{type:"from_float",input:{type:"mul",inputs:[2.5,{type:"from_int",input:{type:"pow",base:{"type":"score",score:"ch_harmonizer.player.experience.level",target:"this"},exponent:2}}]}},right:{type:"add",inputs:[{type:"from_float",input:{type:"mul",inputs:[40.5,{type:"from_int",input:{"type":"score",score:"ch_harmonizer.player.experience.level",target:"this"}}]}},360]}}
execute if score @s ch_harmonizer.player.experience.level matches 32.. store result score @s ch_harmonizer.player.experience run compute entity @s integer {type:"sub",left:{type:"from_float",input:{type:"mul",inputs:[4.5,{type:"from_int",input:{type:"pow",base:{"type":"score",score:"ch_harmonizer.player.experience.level",target:"this"},exponent:2}}]}},right:{type:"add",inputs:[{type:"from_float",input:{type:"mul",inputs:[162.5,{type:"from_int",input:{"type":"score",score:"ch_harmonizer.player.experience.level",target:"this"}}]}},2220]}}
execute if score @s ch_harmonizer.player.experience matches ..0 run scoreboard players set @s ch_harmonizer.player.experience 2147483647