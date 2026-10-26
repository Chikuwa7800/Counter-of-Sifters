$function $(model)/variants/enraged/apply
tag @s add ch_harmonizer.root.condition.enraged
playsound ch_harmonizer:entity.sifter.enraged hostile @a ~ ~ ~ 1 1
execute if entity @s[tag=ch_harmonizer.sifters_without_harmonizer] on vehicle run return run item replace entity @s saddle with saddle[enchantments={"ch_harmonizer:enraged_sifter":1}]
execute on vehicle run item replace entity @s saddle with saddle[enchantments={"ch_harmonizer:enraged_harmonizer":1}]
