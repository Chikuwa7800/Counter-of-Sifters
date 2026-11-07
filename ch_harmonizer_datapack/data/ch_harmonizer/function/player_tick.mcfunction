#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:player_tick
#||
#||    # function
#||        @ch_harmonizer:tick
#||
#|| ------ End ------ ||#
execute if entity @s[tag=ch_harmonizer.complex_particle.post_effect.blur] run function ch_harmonizer:complex_particle/blur/tick
execute if entity @s[tag=ch_harmonizer.complex_particle.post_effect.camera_shake] run function ch_harmonizer:complex_particle/camera_shake/tick
function ch_harmonizer:player/check_class
execute on attacker run tag @s add ch_harmonizer.is_violence
execute if score @s ch_harmonizer.player.cooldown_lift_wand matches 1.. run scoreboard players remove @s ch_harmonizer.player.cooldown_lift_wand 1
execute if predicate ch_harmonizer:has_lift_wand run function ch_harmonizer:item/lift_wand/use