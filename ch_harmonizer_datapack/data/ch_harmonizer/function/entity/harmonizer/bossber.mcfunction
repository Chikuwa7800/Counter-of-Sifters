#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/bossber
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/tick
#||
#|| ------ End ------ ||#
tag @s add ch_harmonizer.has_bossber
function ch_harmonizer:entity/harmonizer/bossbar_name with entity @s data
$bossbar set ch_harmonizer:harmonizer.$(id) color red
function ch_harmonizer:entity/harmonizer/bossbar_max with entity @s data
$bossbar set ch_harmonizer:harmonizer.$(id) players @a[distance=..50]
