#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/animation/stun/play
#||
#||    # function
#||        @ch_harmonizer:entity/floaty_sentinel/behaivor/hurt
#||
#|| ------ End ------ ||#

function z_ch_harmonizer_model:floaty_sentinel/variants/default/apply
execute if entity @s[tag=ch_harmonizer.root.condition.enraged] run function z_ch_harmonizer_model:floaty_sentinel/variants/enraged/apply
function ch_harmonizer:entity/floaty_sentinel/animation/reset
tag @s add ch_custom_entity.behaving
tag @s add ch_harmonizer.stuned
function z_ch_harmonizer_model:floaty_sentinel/animations/stun/play
tag @s add ch_harmonizer.root.animation.stun
scoreboard players reset @s ch_custom_entity.hurted_damage
playsound ch_harmonizer:entity.harmonizer.stun hostile @a ~ ~ ~ 1 2