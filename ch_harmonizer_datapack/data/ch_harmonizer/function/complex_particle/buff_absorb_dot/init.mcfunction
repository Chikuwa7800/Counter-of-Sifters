#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:complex_particle/buff_absorb_dot/init
#||
#||    # function
#||        @ch_harmonizer:complex_particle/buff_absorb_dot/play
#||
#|| ------ End ------ ||#
$data merge entity @s {teleport_duration:1,data:{"start_x":$(start_x),"start_y":$(start_y),"start_z":$(start_z),"end_x":$(end_x),"end_y":$(end_y),"end_z":$(end_z)}}
tag @s add ch_harmonizer.complex_particle
tag @s add ch_harmonizer.complex_particle.buff_absorb_dot
execute store result entity @s data."x" double 0.01 run random value -300..300
execute store result entity @s data."y" double 0.01 run random value -200..200
execute store result entity @s data."z" double 0.01 run random value -300..300

function ch_harmonizer:complex_particle/buff_absorb_dot/random_pos with entity @s data