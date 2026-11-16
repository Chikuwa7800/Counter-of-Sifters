#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:load
#||
#||    # tags/function
#||        @minecraft:load
#||
#|| ------ End ------ ||#

#tellraw @a "再読み込み完了"

scoreboard objectives add ch_harmonizer.random dummy
scoreboard objectives add ch_harmonizer.sifter_amount dummy
scoreboard objectives add ch_harmonizer.axis_x dummy
scoreboard objectives add ch_harmonizer.axis_y dummy
scoreboard objectives add ch_harmonizer.axis_angle dummy
scoreboard objectives add ch_harmonizer.axis_angle_y dummy
scoreboard objectives add ch_harmonizer.set_axis_rerun dummy
scoreboard objectives add ch_harmonizer.movement_rerun dummy
scoreboard objectives add ch_harmonizer.height.own dummy
scoreboard objectives add ch_harmonizer.height.target dummy
scoreboard objectives add ch_harmonizer.target.id dummy
scoreboard objectives add ch_harmonizer.attacked_amount dummy
scoreboard objectives add ch_harmonizer.success_to_moving_forward dummy
scoreboard objectives add ch_harmonizer.amount dummy
scoreboard players set $ch_harmonizer.number.0 ch_harmonizer.amount 0
scoreboard objectives add ch_harmonizer.despawn dummy
scoreboard objectives add ch_harmonizer.despawn.random dummy
scoreboard objectives add ch_harmonizer.check_move dummy
scoreboard objectives add ch_harmonizer.poise dummy
scoreboard objectives add ch_harmonizer.check_distance dummy
scoreboard objectives add ch_harmonizer.burn dummy

scoreboard objectives add ch_harmonizer.attack.cooldown.1 dummy
scoreboard objectives add ch_harmonizer.attack.cooldown.2 dummy
scoreboard objectives add ch_harmonizer.attack.cooldown.3 dummy
scoreboard objectives add ch_harmonizer.attack.cooldown.4 dummy

scoreboard objectives add ch_harmonizer.motion_x1 dummy
scoreboard objectives add ch_harmonizer.motion_x2 dummy
scoreboard objectives add ch_harmonizer.motion_y1 dummy
scoreboard objectives add ch_harmonizer.motion_y2 dummy
scoreboard objectives add ch_harmonizer.motion_z1 dummy
scoreboard objectives add ch_harmonizer.motion_z2 dummy

scoreboard objectives add ch_harmonizer.complex_particles.tick dummy

scoreboard objectives add ch_harmonizer.complex_particles.buff_absorb.count dummy
scoreboard objectives add ch_harmonizer.complex_particles.leech_absorb.count dummy

scoreboard objectives add ch_harmonizer.player.class dummy
scoreboard objectives add ch_harmonizer.player.armor dummy
scoreboard objectives add ch_harmonizer.player.tame_ratio dummy
scoreboard objectives add ch_harmonizer.player.use_lift_wand dummy
scoreboard objectives add ch_harmonizer.player.cooldown_lift_wand dummy
scoreboard objectives add ch_harmonizer.player.experience.point dummy
scoreboard objectives add ch_harmonizer.player.experience.level dummy
scoreboard objectives add ch_harmonizer.player.experience dummy

scoreboard objectives add ch_harmonizer.soul_corrupted.bolt_random dummy
scoreboard objectives add ch_harmonizer.soul_corrupted.bolt dummy

scoreboard objectives add ch_harmonizer.entity.is_tamed dummy

scoreboard objectives add ch_harmonizer.owner dummy
scoreboard objectives add ch_harmonizer.harmonizer_amount dummy

scoreboard objectives add ch_harmonizer.hurt_flash dummy

scoreboard objectives add ch_harmonizer.experience_orb dummy

scoreboard objectives add ch_harmonizer.player.death_count deathCount