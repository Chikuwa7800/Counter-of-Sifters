#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/animation/end_attack
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/animation/backstep/tick
#||        @ch_harmonizer:entity/groobler_sentinel/animation/bite_left/tick
#||        @ch_harmonizer:entity/groobler_sentinel/animation/bite_right/tick
#||        @ch_harmonizer:entity/groobler_sentinel/animation/scratch/tick
#||        @ch_harmonizer:entity/groobler_sentinel/animation/stun/play
#||        @ch_harmonizer:entity/groobler_sentinel/animation/stun/tick
#||
#|| ------ End ------ ||#
function ch_harmonizer:entity/groobler_sentinel/behaivor/can_move
function ch_harmonizer:entity/groobler_sentinel/animation/reset
execute on vehicle run data merge entity @s {Brain:{"memories":{admiring_disabled:{ttl:2147483647}}}}
execute on vehicle run function ch_harmonizer:entity/groobler_sentinel/behaivor/ai_set_target with entity @n[tag=z_ch_harmonizer_model.groobler_sentinel.root] data
execute if entity @s[tag=!ch_harmonizer.root.animation.idle_hostile] run function ch_harmonizer:entity/groobler_sentinel/animation/idle_hostile/play