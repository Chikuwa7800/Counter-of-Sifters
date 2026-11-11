#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/behaivor/ai_set_target
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/animation/end_attack
#||        @ch_harmonizer:entity/groobler_sentinel/behaivor/targeting
#||
#|| ------ End ------ ||#
data merge entity @s {NoAI:1b}
data merge entity @s {NoAI:0b}
$damage @s 0.01 generic_kill by @n[scores={ch_harm_eii.entity_id=$(id)}]
$data merge entity @s {Brain:{memories:{angry_at:{value:[$(0),$(1),$(2),$(3)],ttl:2147483647}}}}