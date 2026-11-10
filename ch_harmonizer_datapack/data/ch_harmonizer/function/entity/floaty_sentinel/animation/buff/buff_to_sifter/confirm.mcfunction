#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/animation/buff/buff_to_sifter/confirm
#||
#||    # function
#||        @ch_harmonizer:entity/floaty_sentinel/animation/buff/tick
#||
#|| ------ End ------ ||#
$execute as @n[tag=z_ch_harmonizer_model.groobler_sentinel.root,tag=ch_harmonizer.sifters,distance=..20] at @s run return run function ch_harmonizer:entity/floaty_sentinel/animation/buff/buff_to_sifter/regenation with entity @n[tag=z_ch_harmonizer_model.floaty_sentinel.root,scores={ch_harm_eii.entity_id=$(id)}] data
$execute as @n[tag=ch_harmonizer.sifters,tag=!ch_harmonizer.root.has_owner,distance=0.01..20] at @s run function ch_harmonizer:entity/floaty_sentinel/animation/buff/buff_to_sifter/regenation with entity @n[tag=z_ch_harmonizer_model.floaty_sentinel.root,scores={ch_harm_eii.entity_id=$(id)}] data
