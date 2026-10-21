#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/baby_sentinel/animation/scratch/play
#||
#||    # function
#||        @ch_harmonizer:entity/baby_sentinel/behaivor/main
#||
#|| ------ End ------ ||#

tag @s add ch_custom_entity.behaving

scoreboard players remove @s[scores={ch_harmonizer.attack.cooldown.4=1..}] ch_harmonizer.attack.cooldown.4 100

function z_ch_harmonizer_model:baby_sentinel/animations/bite/play
tag @s add ch_harmonizer.root.animation.bite