#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/soul_corrupt/apply/poison
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/select
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/select_all
#||
#|| ------ End ------ ||#
tag @s add ch_harmonizer.root.condition.soul_corrupted.Poison
data modify entity @s data."soul_enchant" set value "Poison"
data modify entity @s data."soul_enchant_value" set value "A"
return 1