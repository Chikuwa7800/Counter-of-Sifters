#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:complex_particle/leech_absorb/init
#||
#||    # function
#||        @ch_harmonizer:complex_particle/leech_absorb/play
#||
#|| ------ End ------ ||#
$data merge entity @s {teleport_duration:1,data:{"start_x":$(start_x),"start_y":$(start_y),"start_z":$(start_z),"end_x":$(end_x),"end_y":$(end_y),"end_z":$(end_z)}}
tag @s add ch_harmonizer.complex_particle
tag @s add ch_harmonizer.complex_particle.leech_absorb

function ch_harmonizer:complex_particle/leech_absorb/random_pos with entity @s data