execute if entity @s[tag=ch_harmonizer.complex_particle.buff_absorb] run function ch_harmonizer:complex_particle/buff_absorb/main with entity @s data
execute if entity @s[tag=ch.effect.cry] run function ch_harmonizer:complex_particle/cry/tick
execute if entity @s[tag=ch_harmonizer.complex_particle.buff_start] run function ch_harmonizer:complex_particle/buff_start/main
execute if entity @s[tag=ch_harmonizer.complex_particle.buff_start_inverse] run function ch_harmonizer:complex_particle/buff_start/main_inverse
execute if entity @s[tag=ch_harmonizer.complex_particle.gravity] run function ch_harmonizer:complex_particle/gravity/tick
execute if entity @s[tag=ch_harmonizer.complex_particle.gravity_circle] run function ch_harmonizer:complex_particle/gravity_circle/tick
execute if entity @s[tag=ch_harmonizer.complex_particle.summon_light] run function ch_harmonizer:complex_particle/summon_light/tick