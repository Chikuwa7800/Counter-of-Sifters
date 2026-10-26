function ch_harmonizer:complex_particle/enrage_circle/circle {"particle":"flame","speed":1}
function ch_harmonizer:complex_particle/enrage_circle/circle {"particle":"soul_fire_flame","speed":2}
function ch_harmonizer:complex_particle/enrage_circle/circle {"particle":"copper_fire_flame","speed":3}

execute as @e[tag=ch_harmonzier.sifters,tag=!ch_custom_entity.death,distance=..20] at @s run function ch_harmonizer:complex_particle/enrage_circle/apply_enrage with entity @s data