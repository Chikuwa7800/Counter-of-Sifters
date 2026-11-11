#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/animation/buff/buff_to_sifter/connection
#||
#||    # function
#||        @ch_harmonizer:entity/floaty_sentinel/animation/buff/buff_to_sifter/connection
#||        @ch_harmonizer:entity/floaty_sentinel/animation/buff/buff_to_sifter/regenation
#||
#|| ------ End ------ ||#
particle electric_spark ~ ~ ~ 0.25 0.25 0.25 0 1
$execute positioned ~-0.5 ~-0.5 ~-0.5 unless entity @n[tag=ch_floaty_sentinel.connect_endpoint,scores={ch_harm_eii.entity_id=$(id)},dx=0] positioned ~0.5 ~0.5 ~0.5 positioned ^ ^ ^1 run return run function ch_harmonizer:entity/floaty_sentinel/animation/buff/buff_to_sifter/connection {"id":$(id)}
