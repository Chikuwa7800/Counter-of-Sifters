#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/soul_corrupt/apply/ice
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/select
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/select_all
#||
#|| ------ End ------ ||#
tag @s add ch_harmonizer.root.condition.soul_corrupted.Ice
data modify entity @s data."soul_enchant" set value "Ice"
data modify entity @s data."soul_enchant_value" set value "2"
return 1