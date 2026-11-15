#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/play
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/behaivor/main
#||
#|| ------ End ------ ||#
function ch_harmonizer:entity/groobler_sentinel/animation/reset
tag @s add ch_custom_entity.behaving

function z_ch_harmonizer_model:groobler_sentinel/animations/glob_lob/play
tag @s add ch_harmonizer.root.animation.glob_lob
playsound ch_harmonizer:entity.groobler_sentinel.glob.charge hostile @a ~ ~ ~ 1 1