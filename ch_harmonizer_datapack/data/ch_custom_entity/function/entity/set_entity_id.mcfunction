function entity_id:_set_id
execute store result entity @s data."id" int 1 run scoreboard players get @s eii.entity_id
function bullet_sample:set_entity_id
execute store result entity @s data."bullet_id" int 1 run scoreboard players get @s bullet.entity_id
