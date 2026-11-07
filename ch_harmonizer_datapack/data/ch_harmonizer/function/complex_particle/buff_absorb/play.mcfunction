#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:complex_particle/buff_absorb/play
#||
#||    # function
#||        @ch_harmonizer:complex_particle/buff_absorb/play
#||        @ch_harmonizer:entity/harmonizer/animation/buff/decide_pos_of_buff_absorb
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_harmonizer.complex_particles.buff_absorb.count 1
$execute summon item_display run function ch_harmonizer:complex_particle/buff_absorb/init {"start_x":$(start_x),"start_y":$(start_y),"start_z":$(start_z),"end_x":$(end_x),"end_y":$(end_y),"end_z":$(end_z)}
$execute unless score @s ch_harmonizer.complex_particles.buff_absorb.count matches $(amount).. run function ch_harmonizer:complex_particle/buff_absorb/play {"start_x":$(start_x),"start_y":$(start_y),"start_z":$(start_z),"end_x":$(end_x),"end_y":$(end_y),"end_z":$(end_z)}
