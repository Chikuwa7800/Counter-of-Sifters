#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/wild_sentinel/animation/backstep/play
#||
#||    # function
#||        @ch_harmonizer:entity/wild_sentinel/behaivor/main
#||
#|| ------ End ------ ||#

tag @s remove ch_harmonizer.root.behaive.scratched
tag @s remove ch_harmonizer.root.behaive.bite_lefted
tag @s remove ch_harmonizer.root.behaive.bite_righted
tag @s add ch_harmonizer.root.behaive.backsteped
tag @s add ch_custom_entity.behaving

function z_ch_harmonizer_model:wild_sentinel/animations/backstep/play
tag @s add ch_harmonizer.root.animation.backstep