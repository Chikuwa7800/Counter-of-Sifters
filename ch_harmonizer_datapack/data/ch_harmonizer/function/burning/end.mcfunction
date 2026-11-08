#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:burning/end
#||
#||    # function
#||        @ch_custom_entity:entity/tick_check
#||
#|| ------ End ------ ||#
execute on passengers run data remove entity @s[tag=!z_ch_harmonizer_model.harmonizer.bone.eye,tag=!aj.global.node.iris] brightness
execute if entity @s[tag=z_ch_harmonizer_model.harmonizer.root,tag=!ch_harmonizer.root.condition.enraged,tag=!ch_harmonizer.root.condition.soul_corrupted,tag=ch_harmonizer.root.animation.buff,tag=!ch_harmonizer.root.hurt_flash] if score @s ch_custom_entity.animation.tick matches 43..405 run return run function z_ch_harmonizer_model:harmonizer/variants/energy/apply
execute if entity @s[tag=z_ch_harmonizer_model.harmonizer.root,tag=ch_harmonizer.root.condition.enraged,tag=!ch_harmonizer.root.condition.soul_corrupted,tag=ch_harmonizer.root.animation.buff,tag=!ch_harmonizer.root.hurt_flash] if score @s ch_custom_entity.animation.tick matches 43..405 run return run function z_ch_harmonizer_model:harmonizer/variants/energy_enraged/apply
execute if entity @s[tag=z_ch_harmonizer_model.floaty_sentinel.root,tag=!ch_harmonizer.root.condition.enraged,tag=!ch_harmonizer.root.condition.soul_corrupted,tag=ch_harmonizer.root.animation.buff,tag=!ch_harmonizer.root.hurt_flash] if score @s ch_custom_entity.animation.tick matches 50..300 run return run function z_ch_harmonizer_model:floaty_sentinel/variants/buff/apply
execute if entity @s[tag=z_ch_harmonizer_model.floaty_sentinel.root,tag=ch_harmonizer.root.condition.enraged,tag=!ch_harmonizer.root.condition.soul_corrupted,tag=ch_harmonizer.root.animation.buff,tag=!ch_harmonizer.root.hurt_flash] if score @s ch_custom_entity.animation.tick matches 50..300 run return run function z_ch_harmonizer_model:floaty_sentinel/variants/buff_enraged/apply
$execute if entity @s[tag=!ch_harmonizer.root.condition.soul_corrupted,tag=!ch_harmonizer.root.condition.enraged,tag=!ch_harmonizer.root.hurt_flash] run return run function $(model)/variants/default/apply
$execute if entity @s[tag=ch_harmonizer.root.condition.enraged,tag=!ch_harmonizer.root.condition.soul_corrupted,tag=!ch_harmonizer.root.hurt_flash] run return run function $(model)/variants/enraged/apply
execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted,tag=!ch_harmonizer.root.condition.enraged,tag=!ch_harmonizer.root.hurt_flash] run return run function z_ch_harmonizer_model:harmonizer/variants/soul_corrupted/apply
execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted,tag=ch_harmonizer.root.condition.enraged,tag=!ch_harmonizer.root.hurt_flash] run return run function z_ch_harmonizer_model:harmonizer/variants/soul_corrupted_enraged/apply
execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted,tag=!ch_harmonizer.root.condition.enraged,tag=!ch_harmonizer.root.hurt_flash] run return run function z_ch_harmonizer_model:harmonizer/variants/soul_corrupted/apply
execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted,tag=ch_harmonizer.root.condition.enraged,tag=!ch_harmonizer.root.hurt_flash] run function z_ch_harmonizer_model:harmonizer/variants/soul_corrupted_enraged/apply

$execute if entity @s[tag=!ch_harmonizer.root.condition.soul_corrupted,tag=!ch_harmonizer.root.condition.enraged,tag=ch_harmonizer.root.hurt_flash] run return run function $(model)/variants/hurt/apply
$execute if entity @s[tag=ch_harmonizer.root.condition.enraged,tag=!ch_harmonizer.root.condition.soul_corrupted,tag=ch_harmonizer.root.hurt_flash] run return run function $(model)/variants/hurt_enraged/apply
execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted,tag=!ch_harmonizer.root.condition.enraged,tag=ch_harmonizer.root.hurt_flash] run return run function z_ch_harmonizer_model:harmonizer/variants/hurt_soul_corrupted/apply
execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted,tag=ch_harmonizer.root.condition.enraged,tag=ch_harmonizer.root.hurt_flash] run function z_ch_harmonizer_model:harmonizer/variants/hurt_soul_corrupted_enraged/apply
