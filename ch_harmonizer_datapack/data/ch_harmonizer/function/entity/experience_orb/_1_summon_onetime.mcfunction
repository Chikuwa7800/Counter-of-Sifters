$function ch_harmonizer:entity/experience_orb/_1_summon {"value":$(constant)}
summon area_effect_cloud ~ ~ ~ {Duration:1,custom_particle:{type:"block",block_state:air},Tags:["ch_harmonizer.to_experience"]}
$execute as @n[tag=ch_harmonizer.to_experience] unless data entity @s data."exp" run function ch_harmonizer:entity/experience_orb/ranodm_nums {"min":$(min),"max":$(max)}