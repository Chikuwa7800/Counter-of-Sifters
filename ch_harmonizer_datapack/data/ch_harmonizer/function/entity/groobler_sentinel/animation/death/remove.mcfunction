#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/animation/death/remove
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/animation/death/tick
#||
#|| ------ End ------ ||#
particle poof ~ ~1 ~ 0.5 0.5 0.5 0 10 force
execute on vehicle run kill @s
function z_ch_harmonizer_model:groobler_sentinel/remove/this
$team remove ch_harmonizer.groobler_sentinel.$(id)