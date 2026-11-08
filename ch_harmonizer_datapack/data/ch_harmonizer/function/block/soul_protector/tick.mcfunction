#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:block/soul_protector/tick
#||
#||    # function
#||        @ch_harmonizer:tick
#||
#|| ------ End ------ ||#
particle ominous_spawning ~ ~0.5 ~ 0.0 0.0 0.0 0.5 1
execute unless data entity @s Passengers run return run function ch_harmonizer:block/soul_protector/break_debug
execute on passengers if data entity @s attack run function ch_harmonizer:block/soul_protector/break