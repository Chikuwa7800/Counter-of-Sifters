execute if entity @n[tag=ch_harmonizer.sifters_without_harmonizer,distance=..0.01] run return fail
particle dust{color:13041151,scale:3} ~ ~0.75 ~ 0.25 0.5 0.25 0 50 force
playsound ch_harmonizer:entity.harmonizer.summon hostile @a ~ ~ ~ 1 1
function ch_harmonizer:entity/crested_sentinel/_1_summon