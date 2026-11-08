#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/experience_orb/_1_summon
#||
#||    # function
#||        @ch_harmonizer:entity/experience_orb/ranodm_nums
#||        @ch_harmonizer:entity/experience_orb/_1_summon_onetime
#||
#|| ------ End ------ ||#
$scoreboard players set @s ch_harmonizer.experience_orb $(value)
execute if score @s ch_harmonizer.experience_orb matches 0 run return fail
function ch_harmonizer:entity/experience_orb/select