#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/animation/move/play
#||
#||    # function
#||        @ch_harmonizer:entity/floaty_sentinel/behaivor/random_root
#||
#|| ------ End ------ ||#
function ch_harmonizer:entity/floaty_sentinel/animation/reset

function z_ch_harmonizer_model:floaty_sentinel/animations/move/play
tag @s add ch_harmonizer.root.animation.move
tag @s add ch_custom_entity.behaving
data modify entity @s data."move" set value {"height":0}
