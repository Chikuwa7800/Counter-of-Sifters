tag @s add ch_harmonizer.root.condition.soul_corrupted.Speed
execute store result score @s ch_harmonizer.poise run compute entity @s float {"type":"mul",inputs:[{type:"from_int",input:{"type":"score",score:"ch_harmonizer.poise",target:"this"}},0.75]}
data modify entity @s data."soul_enchant" set value "Speed"
data modify entity @s data."soul_enchant_value" set value "9"
return 1