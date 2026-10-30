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
$bossbar set ch_harmonizer:harmonizer.$(id) max $(max_health)
$bossbar set ch_harmonizer:harmonizer.$(id) players @a[distance=..50]
