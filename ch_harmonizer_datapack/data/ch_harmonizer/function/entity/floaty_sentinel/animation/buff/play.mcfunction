#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/animation/buff/play
#||
#||    # function
#||        @ch_harmonizer:entity/floaty_sentinel/behaivor/random_root
#||
#|| ------ End ------ ||#

tag @s remove ch_harmonizer.root.behaive.gravity_slamed
tag @s remove ch_harmonizer.root.behaive.buffed
tag @s remove ch_harmonizer.root.behaive.swiped
tag @s remove ch_harmonizer.root.behaive.roared
tag @s add ch_harmonizer.root.behaive.buffed
tag @s add ch_custom_entity.behaving

function ch_harmonizer:entity/floaty_sentinel/animation/buff/start_play
tag @s add ch_harmonizer.root.animation.buff