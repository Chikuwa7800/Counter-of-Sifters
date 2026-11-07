#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/soul_corrupt/select
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/about_spawn/type/both
#||        @ch_harmonizer:entity/harmonizer/about_spawn/type/soul_corrupted
#||        @_debug:_1_summon_harmonzier_souled
#||
#|| ------ End ------ ||#
$execute if function ch_harmonizer:entity/harmonizer/soul_corrupt/apply/$(soul_enchantment) run return fail
execute store result score @s ch_harmonizer.amount run random value 1..12
execute if score @s ch_harmonizer.amount matches 1 run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/apply/fire
execute if score @s ch_harmonizer.amount matches 2 run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/apply/ice
execute if score @s ch_harmonizer.amount matches 3 run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/apply/lightning
execute if score @s ch_harmonizer.amount matches 4 run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/apply/melee
execute if score @s ch_harmonizer.amount matches 5 run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/apply/poison
execute if score @s ch_harmonizer.amount matches 6 run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/apply/ranged
execute if score @s ch_harmonizer.amount matches 7 run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/apply/soul_leech
execute if score @s ch_harmonizer.amount matches 8 run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/apply/health with entity @s data
execute if score @s ch_harmonizer.amount matches 9 run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/apply/soul_orbs
execute if score @s ch_harmonizer.amount matches 10 run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/apply/soul_ripple
execute if score @s ch_harmonizer.amount matches 11 run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/apply/soul_suppression with entity @s data
execute if score @s ch_harmonizer.amount matches 12 run function ch_harmonizer:entity/harmonizer/soul_corrupt/apply/speed
