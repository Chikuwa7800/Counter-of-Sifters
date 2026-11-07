#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/sit/play
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/has_owner
#||        @ch_harmonizer:player/tame/success/main
#||
#|| ------ End ------ ||#

function ch_harmonizer:entity/harmonizer/animation/reset
tag @s add ch_custom_entity.behaving
function z_ch_harmonizer_model:harmonizer/animations/sit_start/play
tag @s add ch_harmonizer.root.animation.sit_start
tag @s add ch_harmonizer.root.animation.sit
playsound ch_harmonizer:entity.harmonizer.buff.start.foley hostile @a ~ ~ ~ 2 1