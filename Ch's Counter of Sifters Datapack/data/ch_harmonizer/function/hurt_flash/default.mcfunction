#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:hurt_flash/default
#||
#||    # function
#||        @ch_harmonizer:hurt_flash/tick
#||
#|| ------ End ------ ||#
execute if entity @s[tag=z_ch_harmonizer_model.harmonizer.root,tag=!ch_harmonizer.root.condition.enraged,tag=!ch_harmonizer.root.condition.soul_corrupted,tag=ch_harmonizer.root.animation.buff] if score @s ch_custom_entity.animation.tick matches 43..405 run return run function z_ch_harmonizer_model:harmonizer/variants/energy/apply
execute if entity @s[tag=z_ch_harmonizer_model.harmonizer.root,tag=ch_harmonizer.root.condition.enraged,tag=!ch_harmonizer.root.condition.soul_corrupted,tag=ch_harmonizer.root.animation.buff] if score @s ch_custom_entity.animation.tick matches 43..405 run return run function z_ch_harmonizer_model:harmonizer/variants/energy_enraged/apply
execute if entity @s[tag=z_ch_harmonizer_model.floaty_sentinel.root,tag=!ch_harmonizer.root.condition.enraged,tag=!ch_harmonizer.root.condition.soul_corrupted,tag=ch_harmonizer.root.animation.buff] if score @s ch_custom_entity.animation.tick matches 50..300 run return run function z_ch_harmonizer_model:floaty_sentinel/variants/buff/apply
execute if entity @s[tag=z_ch_harmonizer_model.floaty_sentinel.root,tag=ch_harmonizer.root.condition.enraged,tag=!ch_harmonizer.root.condition.soul_corrupted,tag=ch_harmonizer.root.animation.buff] if score @s ch_custom_entity.animation.tick matches 50..300 run return run function z_ch_harmonizer_model:floaty_sentinel/variants/buff_enraged/apply
$execute if entity @s[tag=!ch_harmonizer.root.condition.soul_corrupted,tag=!ch_harmonizer.root.condition.enraged] run return run function $(model)/variants/default/apply
$execute if entity @s[tag=ch_harmonizer.root.condition.enraged,tag=!ch_harmonizer.root.condition.soul_corrupted] run return run function $(model)/variants/enraged/apply
execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted,tag=!ch_harmonizer.root.condition.enraged] run return run function z_ch_harmonizer_model:harmonizer/variants/soul_corrupted/apply
execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted,tag=ch_harmonizer.root.condition.enraged] run return run function z_ch_harmonizer_model:harmonizer/variants/soul_corrupted_enraged/apply
execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted,tag=!ch_harmonizer.root.condition.enraged] run return run function z_ch_harmonizer_model:harmonizer/variants/soul_corrupted/apply
execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted,tag=ch_harmonizer.root.condition.enraged] run function z_ch_harmonizer_model:harmonizer/variants/soul_corrupted_enraged/apply
