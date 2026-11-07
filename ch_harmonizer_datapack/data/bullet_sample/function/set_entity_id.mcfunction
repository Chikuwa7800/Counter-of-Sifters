#|| --- CrossRefs --- ||#
#|| @bullet_sample:set_entity_id
#||
#||    # function
#||        @ch_custom_entity:entity/set_entity_id
#||
#||    # advancement
#||        @bullet_sample:join_the_world
#||
#|| ------ End ------ ||#
## エンティティid
 # 注意：無改造では負荷軽減並びにバグ対策のためプレイヤーにのみエンティティidを付与しています。
 #      他のエンティティにエンティティidを付与したい際は、
 #      一回のみ対象エンティティを実行者としてこの関数を実行してください。
scoreboard players add $bullet.entity_id_counter bullet.entity_id 1
scoreboard players operation @s bullet.entity_id = $bullet.entity_id_counter bullet.entity_id
tag @s add bullet.has.entity_id
execute if score $bullet.entity_id_counter bullet.entity_id matches 2147483647 run scoreboard players set $bullet.entity_id_counter bullet.entity_id -2147483648
