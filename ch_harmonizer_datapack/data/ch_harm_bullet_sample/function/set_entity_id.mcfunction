#|| --- CrossRefs --- ||#
#|| @ch_harm_bullet_sample:set_entity_id
#||
#||    # function
#||        @ch_custom_entity:entity/set_entity_id
#||
#||    # advancement
#||        @ch_harm_bullet_sample:join_the_world
#||
#|| ------ End ------ ||#
## エンティティid
 # 注意：無改造では負荷軽減並びにバグ対策のためプレイヤーにのみエンティティidを付与しています。
 #      他のエンティティにエンティティidを付与したい際は、
 #      一回のみ対象エンティティを実行者としてこの関数を実行してください。
scoreboard players add $ch_harm.bullet.entity_id_counter ch_harm.bullet.entity_id 1
execute as @e[tag=ch_harm.bullet.has.entity_id] if score $ch_harm.bullet.entity_id_counter ch_harm.bullet.entity_id = @s ch_harm.bullet.entity_id as @n[tag=!ch_harm.bullet.has.entity_id] run return run function ch_harm_bullet_sample:set_entity_id
scoreboard players operation @s ch_harm.bullet.entity_id = $ch_harm.bullet.entity_id_counter ch_harm.bullet.entity_id
tag @s add ch_harm.bullet.has.entity_id
execute if score $ch_harm.bullet.entity_id_counter ch_harm.bullet.entity_id matches 2147483647 run scoreboard players set $ch_harm.bullet.entity_id_counter ch_harm.bullet.entity_id -2147483648
