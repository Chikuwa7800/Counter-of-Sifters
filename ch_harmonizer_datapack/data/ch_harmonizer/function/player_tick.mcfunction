execute if entity @s[tag=ch_harmonizer.complex_particle.post_effect.blur] run function ch_harmonizer:complex_particle/blur/tick
execute if entity @s[tag=ch_harmonizer.complex_particle.post_effect.camera_shake] run function ch_harmonizer:complex_particle/camera_shake/tick
function ch_harmonizer:player/check_class
execute on attacker run tag @s add ch_harmonizer.is_violence