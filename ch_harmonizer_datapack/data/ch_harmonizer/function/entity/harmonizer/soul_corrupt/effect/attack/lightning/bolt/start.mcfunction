#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/lightning/bolt/start
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/lightning/bolt/end
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/lightning/play
#||
#|| ------ End ------ ||#
particle end_rod ^ ^ ^ 0.0 0.0 0.0 0 1
particle end_rod ^ ^ ^0.25 0.0 0.0 0.0 0 1
particle end_rod ^ ^ ^0.5 0.0 0.0 0.0 0 1
particle end_rod ^ ^ ^0.75 0.0 0.0 0.0 0 1
particle dust{color:16774739,scale:1} ^ ^ ^ 0.0125 0.0125 0.0125 0 5
particle dust{color:16774739,scale:1} ^ ^ ^0.25 0.0125 0.0125 0.0125 0 5
particle dust{color:16774739,scale:1} ^ ^ ^0.5 0.0125 0.0125 0.0125 0 5
particle dust{color:16774739,scale:1} ^ ^ ^0.75 0.0125 0.0125 0.0125 0 5
scoreboard players add @s ch_harmonizer.soul_corrupted.bolt 1
execute if score @s ch_harmonizer.soul_corrupted.bolt matches 12.. run return run scoreboard players reset @s ch_harmonizer.soul_corrupted.bolt
execute store result score @s ch_harmonizer.soul_corrupted.bolt_random run random value 0..8
execute if score @s ch_harmonizer.soul_corrupted.bolt_random matches 0 rotated ~ ~ positioned ^ ^ ^1 run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/lightning/bolt/end
execute if score @s ch_harmonizer.soul_corrupted.bolt_random matches 1 rotated ~ ~20 positioned ^ ^ ^1 run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/lightning/bolt/end
execute if score @s ch_harmonizer.soul_corrupted.bolt_random matches 2 rotated ~ ~-20 positioned ^ ^ ^1 run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/lightning/bolt/end
execute if score @s ch_harmonizer.soul_corrupted.bolt_random matches 3 rotated ~20 ~ positioned ^ ^ ^1 run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/lightning/bolt/end
execute if score @s ch_harmonizer.soul_corrupted.bolt_random matches 4 rotated ~-20 ~ positioned ^ ^ ^1 run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/lightning/bolt/end
execute if score @s ch_harmonizer.soul_corrupted.bolt_random matches 5 rotated ~20 ~20 positioned ^ ^ ^1 run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/lightning/bolt/end
execute if score @s ch_harmonizer.soul_corrupted.bolt_random matches 6 rotated ~20 ~-20 positioned ^ ^ ^1 run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/lightning/bolt/end
execute if score @s ch_harmonizer.soul_corrupted.bolt_random matches 7 rotated ~-20 ~20 positioned ^ ^ ^1 run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/lightning/bolt/end
execute if score @s ch_harmonizer.soul_corrupted.bolt_random matches 8 rotated ~-20 ~-20 positioned ^ ^ ^1 run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/lightning/bolt/end
