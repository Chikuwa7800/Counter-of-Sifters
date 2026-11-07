#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:complex_particle/buff_absorb_dot/play
#||
#||    # function
#||        @ch_harmonizer:entity/floaty_sentinel/animation/buff/decide_pos_of_buff_absorb_dot
#||        @ch_harmonizer:entity/harmonizer/animation/buff/decide_pos_of_buff_absorb_dot
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_harmonizer.complex_particles.buff_absorb.count 1
$execute summon item_display run function ch_harmonizer:complex_particle/buff_absorb_dot/init {"start_x":$(start_x),"start_y":$(start_y),"start_z":$(start_z),"end_x":$(end_x),"end_y":$(end_y),"end_z":$(end_z)}
