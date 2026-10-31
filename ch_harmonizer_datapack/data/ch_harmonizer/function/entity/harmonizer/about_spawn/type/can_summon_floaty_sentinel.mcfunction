function ch_harmonizer:entity/harmonizer/_1_summon
data modify entity @n[tag=z_ch_harmonizer_model.harmonizer.root] data."soul_enchant" set value "None"
data modify entity @n[tag=z_ch_harmonizer_model.harmonizer.root] data."soul_enchant_value" set value "Z"
tag @n[tag=z_ch_harmonizer_model.harmonizer.root] add ch_harmonizer.root.condition.can_summon_floaty_sentinel