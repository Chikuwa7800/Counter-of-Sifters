#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:block/soul_protector/break_debug
#||
#||    # function
#||        @ch_harmonizer:block/soul_protector/tick
#||
#|| ------ End ------ ||#
playsound block.tuff.break block @a ~ ~ ~ 1 1
particle block{block_state:"chiseled_tuff_bricks"} ~ ~0.5 ~ 0.35 0.35 0.35 0 15 force
loot spawn ~ ~0.5 ~ loot ch_harmonizer:item/soul_protector
execute on passengers run kill @s
kill @s