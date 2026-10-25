execute if entity @n[tag=ch_harmonizer.sifters_without_harmonizer,distance=..0.01] run return fail
function ch_harmonizer:complex_particle/summon_light/play {"size":1}
playsound ch_harmonizer:entity.harmonizer.summon hostile @a ~ ~ ~ 1 1
function ch_harmonizer:entity/groobler_sentinel/_1_summon