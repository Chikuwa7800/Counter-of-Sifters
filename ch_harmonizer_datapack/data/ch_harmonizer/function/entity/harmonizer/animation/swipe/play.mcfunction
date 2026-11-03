#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/swipe/play
#||
#|| ------ End ------ ||#
function ch_harmonizer:entity/harmonizer/animation/reset

tag @s remove ch_harmonizer.root.behaive.gravity_slamed
tag @s remove ch_harmonizer.root.behaive.buffed
tag @s remove ch_harmonizer.root.behaive.roared
tag @s add ch_harmonizer.root.behaive.swiped
tag @s add ch_custom_entity.behaving

function z_ch_harmonizer_model:harmonizer/animations/swipe/play
tag @s add ch_harmonizer.root.animation.swipe