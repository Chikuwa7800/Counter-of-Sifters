#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/move_to_owner/play
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/behaivor/idle/tick
#||
#|| ------ End ------ ||#
function ch_harmonizer:entity/harmonizer/animation/reset

function z_ch_harmonizer_model:harmonizer/animations/move_start/play
tag @s add ch_harmonizer.root.animation.move_to_owner
tag @s add ch_custom_entity.behaving
$data modify entity @s data."move_to_owner" set value {"tamed_by":$(tamed_by),"height":0}
