execute at @s run particle heart ~ ~2 ~ 1 1 1 0 20 force
execute at @s run playsound ch_harmonizer:entity.harmonizer.eat hostile @a ~ ~ ~ 1 1.5
tag @s add ch_harmonizer.root.has_owner
execute store result entity @s data."tamed_by" float 1 run scoreboard players get @p[tag=ch_harmonizer.player.tame.succeeded] eii.entity_id