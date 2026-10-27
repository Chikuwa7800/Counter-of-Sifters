#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/bossber_amount
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/tick
#||
#|| ------ End ------ ||#
$execute store result bossbar ch_harmonizer:harmonizer.$(id) value run scoreboard players get @s ch_custom_entity.health.now
$bossbar set ch_harmonizer:harmonizer.$(id) players @a[distance=..50]