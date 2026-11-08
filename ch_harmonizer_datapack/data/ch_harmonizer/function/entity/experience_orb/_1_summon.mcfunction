$scoreboard players set @s ch_harmonizer.experience_orb $(value)
execute if score @s ch_harmonizer.experience_orb matches 0 run return fail
function ch_harmonizer:entity/experience_orb/select