#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/baby_sentinel/in_block
#||
#||    # function
#||        @ch_harmonizer:entity/baby_sentinel/tick
#||        @ch_harmonizer:entity/crested_sentinel/tick
#||        @ch_harmonizer:entity/wild_sentinel/tick
#||
#|| ------ End ------ ||#
#execute unless predicate ch_harmonizer:in_block \
 positioned ~0.5 ~ ~ unless predicate ch_harmonizer:in_block \
 positioned ~-0.5 ~ ~ unless predicate ch_harmonizer:in_block \
 positioned ~ ~ ~0.5 unless predicate ch_harmonizer:in_block \
 positioned ~ ~ ~-0.5 unless predicate ch_harmonizer:in_block \
 positioned ~ ~0.5 ~ unless predicate ch_harmonizer:in_block \
 positioned ~0.5 ~ ~0.5 unless predicate ch_harmonizer:in_block \
 positioned ~0.5 ~ ~-0.5 unless predicate ch_harmonizer:in_block \
 positioned ~-0.5 ~ ~0.5 unless predicate ch_harmonizer:in_block \
 positioned ~-0.5 ~ ~-0.5 unless predicate ch_harmonizer:in_block \
 run return run tag @s add ch_harmonizer.suffocating
#tag @s remove ch_harmonizer.suffocating