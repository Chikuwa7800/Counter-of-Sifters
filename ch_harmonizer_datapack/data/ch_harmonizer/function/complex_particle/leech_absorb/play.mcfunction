#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:complex_particle/leech_absorb/play
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_leech/particle
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_harmonizer.complex_particles.leech_absorb.count 1
$execute summon item_display run function ch_harmonizer:complex_particle/leech_absorb/init {"start_x":$(start_x),"start_y":$(start_y),"start_z":$(start_z),"end_x":$(end_x),"end_y":$(end_y),"end_z":$(end_z)}
