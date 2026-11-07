#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:complex_particle/lift/tick
#||
#||    # function
#||        @ch_harmonizer:complex_particle/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_harmonizer.complex_particles.tick 1
execute if score @s ch_harmonizer.complex_particles.tick matches 2 run data modify entity @s item."components"."minecraft:custom_model_data"."flags" set value [true,false,false]
execute if score @s ch_harmonizer.complex_particles.tick matches 2 run data modify entity @s transformation."translation" set value [0,10,0]
execute if score @s ch_harmonizer.complex_particles.tick matches 4 run data modify entity @s item."components"."minecraft:custom_model_data"."flags" set value [false,true,false]
execute if score @s ch_harmonizer.complex_particles.tick matches 4 run data modify entity @s transformation."translation" set value [0,7.5,0]
execute if score @s ch_harmonizer.complex_particles.tick matches 6 run data modify entity @s item."components"."minecraft:custom_model_data"."flags" set value [false,false,true]
execute if score @s ch_harmonizer.complex_particles.tick matches 6 run data modify entity @s transformation."translation" set value [0,5,0]
execute if score @s ch_harmonizer.complex_particles.tick matches 24 run function ch_harmonizer:entity/harmonizer/about_spawn_by_wand/select_type
execute if score @s ch_harmonizer.complex_particles.tick matches 26 run playsound ch_harmonizer:item.lift_wand.close player @a ~ ~ ~ 4 1
execute if score @s ch_harmonizer.complex_particles.tick matches 26 run particle minecraft:falling_dust{block_state:snow} ~ ~5 ~ 2.0 4.0 2.0 0 200
execute if score @s ch_harmonizer.complex_particles.tick matches 26 run kill @s