#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/experience_orb/summon
#||
#||    # function
#||        @ch_harmonizer:entity/experience_orb/select
#||
#|| ------ End ------ ||#
$scoreboard players remove @s ch_harmonizer.experience_orb $(value)
$execute summon experience_orb run function ch_harmonizer:entity/experience_orb/init {"value":$(value)}
execute if score @s ch_harmonizer.experience_orb matches 1.. run function ch_harmonizer:entity/experience_orb/select