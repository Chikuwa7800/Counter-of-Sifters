#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/wild_sentinel/animation/scratch/play
#||
#||    # function
#||        @ch_harmonizer:entity/wild_sentinel/behaivor/main
#||
#|| ------ End ------ ||#

tag @s remove ch_harmonizer.root.behaive.bite_lefted
tag @s remove ch_harmonizer.root.behaive.bite_righted
tag @s remove ch_harmonizer.root.behaive.backsteped
tag @s add ch_harmonizer.root.behaive.scratched
tag @s add ch_custom_entity.behaving

scoreboard players remove @s[scores={ch_harmonizer.attack.cooldown.4=1..}] ch_harmonizer.attack.cooldown.4 75

function z_ch_harmonizer_model:wild_sentinel/animations/attack/play
tag @s add ch_harmonizer.root.animation.scratch
playsound ch_harmonizer:entity.wild_sentinel.growl hostile @a ~ ~ ~ 1 1