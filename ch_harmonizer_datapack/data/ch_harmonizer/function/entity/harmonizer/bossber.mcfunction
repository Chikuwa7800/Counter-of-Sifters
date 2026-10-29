#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/bossber
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/tick
#||
#|| ------ End ------ ||#
tag @s add ch_harmonizer.has_bossber
$execute unless entity @s[tag=ch_harmonizer.root.condition.soul_corrupted] run bossbar add ch_harmonizer:harmonizer.$(id) {translate:"entity.ch_harmonizer.harmonizer"}
$execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted,tag=!ch_harmonizer.root.condition.soul_corrupted.superme] run bossbar add ch_harmonizer:harmonizer.$(id) [{translate:"entity.ch_harmonizer.harmonizer_soul_corrupted"},{text:" "},{text:"$(soul_enchant)",font:"ch_harmonizer:soul_enchantment",color:white},{translate:"entity.ch_harmonizer.harmonizer_soul_corrupted.$(soul_enchant)"}]
$execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted,tag=ch_harmonizer.root.condition.soul_corrupted.superme] run bossbar add ch_harmonizer:harmonizer.$(id) [{translate:"entity.ch_harmonizer.harmonizer_soul_corrupted"},{text:" "},{translate:"entity.ch_harmonizer.harmonizer_soul_corrupted.All"}]
$bossbar set ch_harmonizer:harmonizer.$(id) color red
$bossbar set ch_harmonizer:harmonizer.$(id) max 26600
$execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted,tag=!ch_harmonizer.root.condition.soul_corrupted.superme] run bossbar set ch_harmonizer:harmonizer.$(id) max 133000
$execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted,tag=ch_harmonizer.root.condition.soul_corrupted.superme] run bossbar set ch_harmonizer:harmonizer.$(id) max 266000
$bossbar set ch_harmonizer:harmonizer.$(id) players @a[distance=..50]
