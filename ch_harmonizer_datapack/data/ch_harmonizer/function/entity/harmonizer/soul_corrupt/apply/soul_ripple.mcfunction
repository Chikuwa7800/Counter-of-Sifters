#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/soul_corrupt/apply/soul_ripple
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/select
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/select_all
#||
#|| ------ End ------ ||#
tag @s add ch_harmonizer.root.condition.soul_corrupted.SoulRipple
data modify entity @s data."soul_enchant" set value "SoulRipple"
data modify entity @s data."soul_enchant_value" set value "8"
return 1