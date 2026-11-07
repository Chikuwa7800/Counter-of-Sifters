#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/wild_sentinel/animation/death/remove
#||
#||    # function
#||        @ch_harmonizer:entity/crested_sentinel/animation/death/tick
#||        @ch_harmonizer:entity/wild_sentinel/animation/death/tick
#||
#|| ------ End ------ ||#
particle poof ~ ~1 ~ 0.5 0.5 0.5 0 10 force
execute on vehicle run kill @s
function z_ch_harmonizer_model:wild_sentinel/remove/this
$team remove ch_harmonizer.wild_sentinel.$(id)