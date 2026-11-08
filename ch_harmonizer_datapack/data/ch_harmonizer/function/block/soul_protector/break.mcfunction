#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:block/soul_protector/break
#||
#||    # function
#||        @ch_harmonizer:block/soul_protector/tick
#||
#|| ------ End ------ ||#
playsound block.stone.break block @a ~ ~ ~ 1 1
particle block{block_state:"polished_tuff"} ~ ~0.5 ~ 0.1 0.1 0.1 0 15 force
execute on attacker if entity @s[gamemode=!creative,gamemode=!spectator] run loot spawn ~ ~0.5 ~ loot ch_harmonizer:item/soul_protector
execute on vehicle run kill @s
kill @s