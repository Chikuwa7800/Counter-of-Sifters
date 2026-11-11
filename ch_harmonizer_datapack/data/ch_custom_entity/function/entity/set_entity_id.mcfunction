#|| --- CrossRefs --- ||#
#|| @ch_custom_entity:entity/set_entity_id
#||
#||    # function
#||        @z_ch_harmonizer_model:baby_sentinel/summon
#||        @z_ch_harmonizer_model:crested_sentinel/summon
#||        @z_ch_harmonizer_model:floaty_sentinel/summon
#||        @z_ch_harmonizer_model:groobler_sentinel/summon
#||        @z_ch_harmonizer_model:harmonizer/summon
#||        @z_ch_harmonizer_model:wild_sentinel/summon
#||
#|| ------ End ------ ||#
function ch_harm_entity_id:_set_id
execute store result entity @s data."id" int 1 run scoreboard players get @s ch_harm_eii.entity_id
function ch_harm_bullet_sample:set_entity_id
execute store result entity @s data."bullet_id" int 1 run scoreboard players get @s ch_harm.bullet.entity_id
