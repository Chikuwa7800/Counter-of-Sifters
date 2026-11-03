#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/behaivor/idle/start
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/behaivor/set_target
#||        @ch_harmonizer:entity/groobler_sentinel/_1_summon
#||
#|| ------ End ------ ||#
execute if entity @s[tag=ch_harmonizer.root.behaive.idle] run return fail
function ch_harmonizer:entity/groobler_sentinel/animation/reset
tag @s add ch_harmonizer.root.behaive.idle
tag @s add ch_custom_entity.behaving
function ch_harmonizer:entity/groobler_sentinel/behaivor/can_move
execute on vehicle run data remove entity @s Brain."memories"."minecraft:angry_at"
execute on vehicle run data remove entity @s data."target_id"
execute on vehicle run data merge entity @s {NoAI:1b}
execute on vehicle run data merge entity @s {NoAI:0b}
tag @s remove ch_harmonizer.root.has_permanent_target