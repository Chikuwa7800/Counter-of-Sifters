#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/buff/play
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/behaivor/special
#||
#|| ------ End ------ ||#
function ch_harmonizer:entity/harmonizer/animation/reset

tag @s remove ch_harmonizer.root.behaive.gravity_slamed
tag @s remove ch_harmonizer.root.behaive.buffed
tag @s remove ch_harmonizer.root.behaive.swiped
tag @s remove ch_harmonizer.root.behaive.roared
tag @s add ch_harmonizer.root.behaive.buffed
tag @s add ch_custom_entity.behaving

function ch_harmonizer:entity/harmonizer/animation/buff/start_play
tag @s add ch_harmonizer.root.animation.buff