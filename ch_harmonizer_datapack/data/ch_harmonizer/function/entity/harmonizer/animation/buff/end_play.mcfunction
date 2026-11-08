#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/buff/end_play
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/buff/tick
#||
#|| ------ End ------ ||#
playsound ch_harmonizer:entity.harmonizer.buff.start.foley hostile @a ~ ~ ~ 2 1
execute if entity @s[tag=!ch_harmonizer.root.condition.soul_corrupted,tag=!ch_harmonizer.root.hurt_flash] run function z_ch_harmonizer_model:harmonizer/variants/default/apply
execute if entity @s[tag=ch_harmonizer.root.condition.enraged,tag=!ch_harmonizer.root.condition.soul_corrupted,tag=!ch_harmonizer.root.hurt_flash] run function z_ch_harmonizer_model:harmonizer/variants/enraged/apply
execute if entity @s[tag=ch_harmonizer.root.condition.enraged,tag=ch_harmonizer.root.condition.soul_corrupted,tag=!ch_harmonizer.root.hurt_flash] run function z_ch_harmonizer_model:harmonizer/variants/soul_corrupted_enraged/apply
scoreboard players set @s ch_custom_entity.animation.tick 406
function z_ch_harmonizer_model:harmonizer/animations/pause_all
function z_ch_harmonizer_model:harmonizer/animations/buff_stop/play