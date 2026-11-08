#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/experience_orb/_1_summon_onetime
#||
#||    # function
#||        @ch_harmonizer:entity/baby_sentinel/animation/death/play
#||        @ch_harmonizer:entity/crested_sentinel/animation/death/play
#||        @ch_harmonizer:entity/floaty_sentinel/animation/death/play
#||        @ch_harmonizer:entity/groobler_sentinel/animation/death/play
#||        @ch_harmonizer:entity/harmonizer/animation/death/play
#||        @ch_harmonizer:entity/wild_sentinel/animation/death/play
#||
#|| ------ End ------ ||#
$function ch_harmonizer:entity/experience_orb/_1_summon {"value":$(constant)}
summon area_effect_cloud ~ ~ ~ {Duration:1,custom_particle:{type:"block",block_state:air},Tags:["ch_harmonizer.to_experience"]}
$execute as @n[tag=ch_harmonizer.to_experience] unless data entity @s data."exp" run function ch_harmonizer:entity/experience_orb/ranodm_nums {"min":$(min),"max":$(max)}