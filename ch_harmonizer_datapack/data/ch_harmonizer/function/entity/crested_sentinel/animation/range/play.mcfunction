#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/crested_sentinel/animation/scratch/play
#||
#||    # function
#||        @ch_harmonizer:entity/crested_sentinel/behaivor/main
#||
#|| ------ End ------ ||#
function ch_harmonizer:entity/crested_sentinel/animation/reset
tag @s add ch_custom_entity.behaving

function z_ch_harmonizer_model:crested_sentinel/animations/range/play
tag @s add ch_harmonizer.root.animation.range
playsound ch_harmonizer:entity.crested_sentinel.range_prep hostile @a ~ ~ ~ 1 1