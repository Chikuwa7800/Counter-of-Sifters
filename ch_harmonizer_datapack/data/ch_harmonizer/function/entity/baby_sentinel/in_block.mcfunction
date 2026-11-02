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