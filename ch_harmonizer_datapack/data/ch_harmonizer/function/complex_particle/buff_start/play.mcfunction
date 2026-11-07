#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:complex_particle/buff_start/play
#||
#|| ------ End ------ ||#
#
execute positioned ~1 ~ ~1 rotated 0 0 summon item_display run function ch_harmonizer:complex_particle/buff_start/init
execute positioned ~-1 ~ ~1 rotated 0 0 summon item_display run function ch_harmonizer:complex_particle/buff_start/init_inverse

#
execute positioned ~1 ~ ~-1 rotated 180 0 summon item_display run function ch_harmonizer:complex_particle/buff_start/init_inverse
execute positioned ~-1 ~ ~-1 rotated 180 0 summon item_display run function ch_harmonizer:complex_particle/buff_start/init


execute positioned ~-1 ~ ~1 rotated 90 0 summon item_display run function ch_harmonizer:complex_particle/buff_start/init
execute positioned ~-1 ~ ~-1 rotated 90 0 summon item_display run function ch_harmonizer:complex_particle/buff_start/init_inverse


execute positioned ~1 ~ ~1 rotated 270 0 summon item_display run function ch_harmonizer:complex_particle/buff_start/init_inverse
execute positioned ~1 ~ ~-1 rotated 270 0 summon item_display run function ch_harmonizer:complex_particle/buff_start/init
