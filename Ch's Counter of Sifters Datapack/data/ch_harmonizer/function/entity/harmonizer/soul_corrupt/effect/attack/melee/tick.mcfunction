#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/melee/tick
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_harm.bullet.10 1
execute if score @s ch_harm.bullet.10 matches 1 rotated ~36 ~ positioned ~ ~1.5 ~ run particle sweep_attack ^ ^ ^4 0.05 0.05 0.05 0 3 force
execute if score @s ch_harm.bullet.10 matches 1 rotated ~36 ~ positioned ~ ~1.5 ~ run particle gust ^ ^ ^4 0.05 0.05 0.05 0 3 force
execute if score @s ch_harm.bullet.10 matches 1 rotated ~36 ~ positioned ~ ~1.5 ~ run return run particle poof ^ ^ ^4 0.0 0.0 0.0 0 1 force
execute if score @s ch_harm.bullet.10 matches 2 rotated ~72 ~ positioned ~ ~1.5 ~ run particle sweep_attack ^ ^ ^4 0.05 0.05 0.05 0 3 force
execute if score @s ch_harm.bullet.10 matches 2 rotated ~72 ~ positioned ~ ~1.5 ~ run particle gust ^ ^ ^4 0.05 0.05 0.05 0 3 force
execute if score @s ch_harm.bullet.10 matches 2 rotated ~72 ~ positioned ~ ~1.5 ~ run return run particle poof ^ ^ ^4 0.0 0.0 0.0 0 1 force
execute if score @s ch_harm.bullet.10 matches 3 rotated ~108 ~ positioned ~ ~1.5 ~ run particle sweep_attack ^ ^ ^4 0.05 0.05 0.05 0 3 force
execute if score @s ch_harm.bullet.10 matches 3 rotated ~108 ~ positioned ~ ~1.5 ~ run particle gust ^ ^ ^4 0.05 0.05 0.05 0 3 force
execute if score @s ch_harm.bullet.10 matches 3 rotated ~108 ~ positioned ~ ~1.5 ~ run return run particle poof ^ ^ ^4 0.0 0.0 0.0 0 1 force
execute if score @s ch_harm.bullet.10 matches 4 rotated ~144 ~ positioned ~ ~1.5 ~ run particle sweep_attack ^ ^ ^4 0.05 0.05 0.05 0 3 force
execute if score @s ch_harm.bullet.10 matches 4 rotated ~144 ~ positioned ~ ~1.5 ~ run particle gust ^ ^ ^4 0.05 0.05 0.05 0 3 force
execute if score @s ch_harm.bullet.10 matches 4 rotated ~144 ~ positioned ~ ~1.5 ~ run return run particle poof ^ ^ ^4 0.0 0.0 0.0 0 1 force
execute if score @s ch_harm.bullet.10 matches 5 rotated ~180 ~ positioned ~ ~1.5 ~ run particle sweep_attack ^ ^ ^4 0.05 0.05 0.05 0 3 force
execute if score @s ch_harm.bullet.10 matches 5 rotated ~180 ~ positioned ~ ~1.5 ~ run particle gust ^ ^ ^4 0.05 0.05 0.05 0 3 force
execute if score @s ch_harm.bullet.10 matches 5 rotated ~180 ~ positioned ~ ~1.5 ~ run return run particle poof ^ ^ ^4 0.0 0.0 0.0 0 1 force
execute if score @s ch_harm.bullet.10 matches 6 rotated ~216 ~ positioned ~ ~1.5 ~ run particle sweep_attack ^ ^ ^4 0.05 0.05 0.05 0 3 force
execute if score @s ch_harm.bullet.10 matches 6 rotated ~216 ~ positioned ~ ~1.5 ~ run particle gust ^ ^ ^4 0.05 0.05 0.05 0 3 force
execute if score @s ch_harm.bullet.10 matches 6 rotated ~216 ~ positioned ~ ~1.5 ~ run return run particle poof ^ ^ ^4 0.0 0.0 0.0 0 1 force
execute if score @s ch_harm.bullet.10 matches 7 rotated ~252 ~ positioned ~ ~1.5 ~ run particle sweep_attack ^ ^ ^4 0.05 0.05 0.05 0 3 force
execute if score @s ch_harm.bullet.10 matches 7 rotated ~252 ~ positioned ~ ~1.5 ~ run particle gust ^ ^ ^4 0.05 0.05 0.05 0 3 force
execute if score @s ch_harm.bullet.10 matches 7 rotated ~252 ~ positioned ~ ~1.5 ~ run return run particle poof ^ ^ ^4 0.0 0.0 0.0 0 1 force
execute if score @s ch_harm.bullet.10 matches 8 rotated ~288 ~ positioned ~ ~1.5 ~ run particle sweep_attack ^ ^ ^4 0.05 0.05 0.05 0 3 force
execute if score @s ch_harm.bullet.10 matches 8 rotated ~288 ~ positioned ~ ~1.5 ~ run particle gust ^ ^ ^4 0.05 0.05 0.05 0 3 force
execute if score @s ch_harm.bullet.10 matches 8 rotated ~288 ~ positioned ~ ~1.5 ~ run return run particle poof ^ ^ ^4 0.0 0.0 0.0 0 1 force
execute if score @s ch_harm.bullet.10 matches 9 rotated ~324 ~ positioned ~ ~1.5 ~ run particle sweep_attack ^ ^ ^4 0.05 0.05 0.05 0 3 force
execute if score @s ch_harm.bullet.10 matches 9 rotated ~324 ~ positioned ~ ~1.5 ~ run particle gust ^ ^ ^4 0.05 0.05 0.05 0 3 force
execute if score @s ch_harm.bullet.10 matches 9 rotated ~324 ~ positioned ~ ~1.5 ~ run particle poof ^ ^ ^4 0.0 0.0 0.0 0 1 force
execute if score @s ch_harm.bullet.10 matches 10 rotated ~360 ~ positioned ~ ~1.5 ~ run particle sweep_attack ^ ^ ^4 0.05 0.05 0.05 0 3 force
execute if score @s ch_harm.bullet.10 matches 10 rotated ~360 ~ positioned ~ ~1.5 ~ run particle gust ^ ^ ^4 0.05 0.05 0.05 0 3 force
execute if score @s ch_harm.bullet.10 matches 10 rotated ~360 ~ positioned ~ ~1.5 ~ run particle poof ^ ^ ^4 0.0 0.0 0.0 0 1 force
execute if score @s ch_harm.bullet.10 matches 10.. run tag @s remove ch_harmonizer.root.effect.melee
execute if score @s ch_harm.bullet.10 matches 10.. run scoreboard players reset @s ch_harm.bullet.10