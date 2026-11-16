#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:complex_particle/gravity_circle/tick
#||
#||    # function
#||        @ch_harmonizer:complex_particle/tick
#||
#|| ------ End ------ ||#
#タイマー設定
  execute unless entity @s[scores={ch_harmonizer.complex_particles.tick=0..}] run scoreboard players set @s ch_harmonizer.complex_particles.tick 0

#タイマーを動かす
 scoreboard players add @s ch_harmonizer.complex_particles.tick 1

#テキストディスプレイの中身を書き換える
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=1..40}] run rotate @s ~-10 0
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=1..40}] run tp @s ~ ~0.25 ~
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=1..5}] run function ch_harmonizer:complex_particle/gravity_circle/particle {"distance":10}
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=6..10}] run function ch_harmonizer:complex_particle/gravity_circle/particle {"distance":8}
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=11..15}] run function ch_harmonizer:complex_particle/gravity_circle/particle {"distance":6}
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=16..20}] run function ch_harmonizer:complex_particle/gravity_circle/particle {"distance":4.5}
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=21..25}] run function ch_harmonizer:complex_particle/gravity_circle/particle {"distance":4.25}
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=26..30}] run function ch_harmonizer:complex_particle/gravity_circle/particle {"distance":4}
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=31..40}] run function ch_harmonizer:complex_particle/gravity_circle/particle {"distance":3.75}
 #消去
  execute if entity @s[scores={ch_harmonizer.complex_particles.tick=40..}] run kill @s