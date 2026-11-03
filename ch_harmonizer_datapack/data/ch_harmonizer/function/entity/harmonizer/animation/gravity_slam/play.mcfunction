#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/gravity_slam/play
#||
#|| ------ End ------ ||#
function ch_harmonizer:entity/harmonizer/animation/reset
tag @s remove ch_harmonizer.root.behaive.buffed
tag @s remove ch_harmonizer.root.behaive.swiped
tag @s remove ch_harmonizer.root.behaive.roared
tag @s add ch_harmonizer.root.behaive.gravity_slamed
tag @s add ch_custom_entity.behaving

function z_ch_harmonizer_model:harmonizer/animations/gravity_slam/play
tag @s add ch_harmonizer.root.animation.gravity_slam
playsound ch_harmonizer:entity.harmonizer.gravity_slam.start.vocal hostile @a ~ ~ ~ 2 1