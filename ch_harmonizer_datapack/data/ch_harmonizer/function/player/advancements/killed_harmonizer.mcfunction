#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:player/advancements/killed_harmonizer
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/death/play
#||
#|| ------ End ------ ||#
$tag @s remove ch_harmonizer.player.attacked_to_harmonizer.$(id)
tag @s remove ch_harmonizer.player.attacked_to_harmonizer
advancement grant @s only ch_harmonizer:kill_harmonizer