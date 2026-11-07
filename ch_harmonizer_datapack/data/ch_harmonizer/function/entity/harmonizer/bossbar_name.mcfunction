#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/bossbar_name
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/bossber
#||
#|| ------ End ------ ||#
$execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted,tag=!ch_harmonizer.root.condition.soul_corrupted.spureme] run return run bossbar add ch_harmonizer:harmonizer.$(id) [{translate:"entity.ch_harmonizer.harmonizer_soul_corrupted"},{text:" "},{text:"$(soul_enchant_value)",font:"ch_harmonizer:soul_enchantment",color:white},{translate:"entity.ch_harmonizer.harmonizer_soul_corrupted.$(soul_enchant)"}]
$execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted,tag=ch_harmonizer.root.condition.soul_corrupted.spureme] run return run bossbar add ch_harmonizer:harmonizer.$(id) [{translate:"entity.ch_harmonizer.harmonizer_soul_corrupted"},{text:" "},{text:"C",font:"ch_harmonizer:soul_enchantment",color:white},{translate:"entity.ch_harmonizer.harmonizer_soul_corrupted.All"}]
$bossbar add ch_harmonizer:harmonizer.$(id) [{translate:"entity.ch_harmonizer.harmonizer"}]