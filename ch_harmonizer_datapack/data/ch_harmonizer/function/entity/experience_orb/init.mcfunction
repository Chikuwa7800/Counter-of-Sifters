#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/experience_orb/init
#||
#||    # function
#||        @ch_harmonizer:entity/experience_orb/summon
#||
#|| ------ End ------ ||#
$data modify entity @s Value set value $(value)
execute store result entity @s Motion[0] float 0.001 run random value -0125..0125
execute store result entity @s Motion[1] float 0.001 run random value 0125..0250
execute store result entity @s Motion[2] float 0.001 run random value -0125..0125