advancement revoke @s only ch_harmonizer:tame
execute store result score @s ch_harmonizer.player.tame_ratio run random value 1..100
execute if score @s ch_harmonizer.player.tame_ratio matches 6..100 anchored eyes positioned ^ ^ ^0.1 run function ch_harmonizer:player/tame/failed
execute if score @s ch_harmonizer.player.tame_ratio matches 1..5 anchored eyes positioned ^ ^ ^0.1 run function ch_harmonizer:player/tame/succeeded