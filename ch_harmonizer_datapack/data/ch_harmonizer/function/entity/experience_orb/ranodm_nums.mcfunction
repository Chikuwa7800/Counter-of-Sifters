#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/experience_orb/ranodm_nums
#||
#||    # function
#||        @ch_harmonizer:entity/experience_orb/_1_summon_onetime
#||
#|| ------ End ------ ||#
$execute store result entity @s data."value" int 1 run random value $(min)..$(max)
function ch_harmonizer:entity/experience_orb/_1_summon with entity @s data