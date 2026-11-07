#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/tick
#||
#|| ------ End ------ ||#

function ch_harmonizer:entity/groobler_sentinel/despawn

execute if entity @s[tag=ch_harmonizer.root.hurt_flash] run function ch_harmonizer:hurt_flash/tick with entity @s data

execute if entity @s[tag=ch_harmonizer.root.animation.death] run return run function ch_harmonizer:entity/groobler_sentinel/animation/death/tick

function ch_harmonizer:entity/groobler_sentinel/check_death with entity @s data

execute if entity @s[tag=ch_harmonizer.root.animation.death] run return fail

scoreboard players remove @s[scores={ch_harmonizer.attack.cooldown.1=1..}] ch_harmonizer.attack.cooldown.1 1
scoreboard players remove @s[scores={ch_harmonizer.attack.cooldown.2=1..}] ch_harmonizer.attack.cooldown.2 1

execute if entity @s[tag=ch_harmonizer.root.animation.stun] run return run function ch_harmonizer:entity/groobler_sentinel/animation/stun/tick

function ch_harmonizer:entity/groobler_sentinel/rotate with entity @s data

function ch_harmonizer:entity/groobler_sentinel/move with entity @s data

execute if entity @s[tag=ch_harmonizer.root.animation.glob_lob] run function ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/tick with entity @s data
execute if entity @s[tag=ch_harmonizer.root.animation.strike] run function ch_harmonizer:entity/groobler_sentinel/animation/strike/tick with entity @s data

execute if entity @s[tag=ch_harmonizer.root.behaive.idle] run function ch_harmonizer:entity/groobler_sentinel/behaivor/idle/tick