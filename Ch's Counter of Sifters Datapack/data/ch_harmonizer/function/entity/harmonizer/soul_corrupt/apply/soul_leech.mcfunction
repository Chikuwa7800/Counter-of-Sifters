#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/soul_corrupt/apply/soul_leech
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/select
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/select_all
#||
#|| ------ End ------ ||#
tag @s add ch_harmonizer.root.condition.soul_corrupted.SoulLeech
data modify entity @s data."soul_enchant" set value "SoulLeech"
data modify entity @s data."soul_enchant_value" set value "3"
return 1