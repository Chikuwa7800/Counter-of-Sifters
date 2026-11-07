#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:complex_particle/tick
#||
#||    # function
#||        @ch_harmonizer:tick
#||
#|| ------ End ------ ||#
execute if entity @s[tag=ch_harmonizer.complex_particle.buff_absorb] run function ch_harmonizer:complex_particle/buff_absorb/main with entity @s data
execute if entity @s[tag=ch.effect.cry] run function ch_harmonizer:complex_particle/cry/tick
execute if entity @s[tag=ch_harmonizer.complex_particle.buff_start] run function ch_harmonizer:complex_particle/buff_start/main
execute if entity @s[tag=ch_harmonizer.complex_particle.buff_start_inverse] run function ch_harmonizer:complex_particle/buff_start/main_inverse
execute if entity @s[tag=ch_harmonizer.complex_particle.gravity] run function ch_harmonizer:complex_particle/gravity/tick
execute if entity @s[tag=ch_harmonizer.complex_particle.gravity_circle] run function ch_harmonizer:complex_particle/gravity_circle/tick
execute if entity @s[tag=ch_harmonizer.complex_particle.summon_light] run function ch_harmonizer:complex_particle/summon_light/tick
execute if entity @s[tag=ch_harmonizer.complex_particle.gravity_core] run function ch_harmonizer:complex_particle/gravity_core/tick
execute if entity @s[tag=ch_harmonizer.complex_particle.explotion] run function ch_harmonizer:complex_particle/explotion/tick
execute if entity @s[tag=ch_harmonizer.complex_particle.soul_suppression] run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_suppression/check
execute if entity @s[tag=ch_harmonizer.complex_particle.soul_ripple] run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_ripple/tick with entity @s data
execute if entity @s[tag=ch_harmonizer.complex_particle.lift] run function ch_harmonizer:complex_particle/lift/tick
execute if entity @s[tag=ch_harmonizer.complex_particle.lift_absorb] run function ch_harmonizer:complex_particle/lift_absorb/tick with entity @s data