#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/roar/summon_groobler_sentinel
#||
#|| ------ End ------ ||#
execute if entity @n[tag=ch_harmonizer.sifters_without_harmonizer,distance=..0.01] run return fail
execute if entity @n[type=!#ch_harm_bullet_sample:cannot_hurt_entities,distance=..0.01] run return fail
function ch_harmonizer:complex_particle/summon_light/play {"size":1}
playsound ch_harmonizer:entity.harmonizer.summon hostile @a ~ ~ ~ 1 1
function ch_harmonizer:entity/groobler_sentinel/_1_summon