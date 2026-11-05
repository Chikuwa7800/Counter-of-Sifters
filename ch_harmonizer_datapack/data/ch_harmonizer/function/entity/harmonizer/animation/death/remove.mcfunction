#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/death/remove
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/death/tick
#||
#|| ------ End ------ ||#
execute positioned ^ ^ ^-2 run particle poof ~ ~8 ~ 2 4 2 0 30 force
$kill @n[tag=ch_harmonizer.complex_particle.soul_suppression,scores={eii.entity_id=$(id)}]
$bossbar remove ch_harmonizer:harmonizer.$(id)
$team remove ch_harmonizer.harmonizer.$(id)
$tag @e[tag=ch_harmonizer.is_violence.$(id)] remove ch_harmonizer.is_violence.$(id)
function z_ch_harmonizer_model:harmonizer/remove/this