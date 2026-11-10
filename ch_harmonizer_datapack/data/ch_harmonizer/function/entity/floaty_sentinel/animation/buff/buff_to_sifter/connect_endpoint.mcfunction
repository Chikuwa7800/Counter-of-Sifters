#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/animation/buff/buff_to_sifter/connect_endpoint
#||
#||    # function
#||        @ch_harmonizer:entity/floaty_sentinel/animation/buff/buff_to_sifter/regenation
#||
#|| ------ End ------ ||#
data merge entity @s {Tags:["ch_floaty_sentinel.connect_endpoint"],Duration:1,custom_particle:{type:"block",block_state:"air"}}
$scoreboard players set @s ch_harm_eii.entity_id $(id)