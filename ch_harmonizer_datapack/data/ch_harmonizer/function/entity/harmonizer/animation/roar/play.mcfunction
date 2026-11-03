#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/roar/play
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/behaivor/idle/find_target
#||        @ch_harmonizer:entity/harmonizer/behaivor/special
#||
#|| ------ End ------ ||#
function ch_harmonizer:entity/harmonizer/animation/reset

tag @s remove ch_harmonizer.root.behaive.gravity_slamed
tag @s remove ch_harmonizer.root.behaive.buffed
tag @s remove ch_harmonizer.root.behaive.swiped
tag @s add ch_harmonizer.root.behaive.roared
tag @s add ch_custom_entity.behaving

function z_ch_harmonizer_model:harmonizer/animations/roar/play
tag @s add ch_harmonizer.root.animation.roar