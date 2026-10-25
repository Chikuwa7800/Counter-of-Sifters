#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/wild_sentinel/animation/bite_right/play
#||
#||    # function
#||        @ch_harmonizer:entity/wild_sentinel/behaivor/main
#||
#|| ------ End ------ ||#

tag @s remove ch_harmonizer.root.behaive.scratched
tag @s remove ch_harmonizer.root.behaive.bite_lefted
tag @s remove ch_harmonizer.root.behaive.backsteped
tag @s add ch_harmonizer.root.behaive.bite_righted
tag @s add ch_custom_entity.behaving

function z_ch_harmonizer_model:wild_sentinel/animations/attack_2_right/play
tag @s add ch_harmonizer.root.animation.bite_right
playsound ch_harmonizer:entity.wild_sentinel.growl hostile @a ~ ~ ~ 1 1