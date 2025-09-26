# (Since 20230528) bug fix: minecart would never depart if scoreboard value 'ftcarttimer' disappears (may be caused by player rejoining the map)
execute as @s[type=minecart,tag=delay_east] unless entity @s[scores={ftcarttimer=0..}] run scoreboard players set @s ftcarttimer 1
execute as @s[type=minecart,tag=delay_south] unless entity @s[scores={ftcarttimer=0..}] run scoreboard players set @s ftcarttimer 1
execute as @s[type=minecart,tag=delay_west] unless entity @s[scores={ftcarttimer=0..}] run scoreboard players set @s ftcarttimer 1
execute as @s[type=minecart,tag=delay_north] unless entity @s[scores={ftcarttimer=0..}] run scoreboard players set @s ftcarttimer 1

# subway control loop function (east)
execute as @s[tag=delay_east,type=minecart] run data merge entity @s {Motion:[0d,0d,0d]}
tag @s[tag=delay_east,type=minecart,scores={ftcarttimer=1},nbt={Motion:[0d,0d,0d]}] add delay_east_end
tag @s[type=minecart,tag=delay_east_end] remove delay_east
tag @s[tag=delay_east_end,type=minecart,scores={ftcarttimer=0}] remove delay_east_end
execute as @s[tag=delay_east_end,type=minecart] run data merge entity @s {Motion:[0.25d,0d,0d]}
tag @s[tag=delay_east_end,type=minecart,nbt={Invulnerable:0b}] add already_departed
tag @s[type=minecart,tag=delay_east_end,nbt={Invulnerable:0b}] remove psd_mode

# subway control loop function (south)
execute as @s[tag=delay_south,type=minecart] run data merge entity @s {Motion:[0d,0d,0d]}
tag @s[tag=delay_south,type=minecart,scores={ftcarttimer=1},nbt={Motion:[0d,0d,0d]}] add delay_south_end
tag @s[type=minecart,tag=delay_south_end] remove delay_south
tag @s[tag=delay_south_end,type=minecart,scores={ftcarttimer=0}] remove delay_south_end
execute as @s[tag=delay_south_end,type=minecart] run data merge entity @s {Motion:[0d,0d,0.25d]}
tag @s[tag=delay_south_end,type=minecart,nbt={Invulnerable:0b}] add already_departed
tag @s[type=minecart,tag=delay_south_end,nbt={Invulnerable:0b}] remove psd_mode

# subway control loop function (west)
execute as @s[tag=delay_west,type=minecart] run data merge entity @s {Motion:[0d,0d,0d]}
tag @s[tag=delay_west,type=minecart,scores={ftcarttimer=1},nbt={Motion:[0d,0d,0d]}] add delay_west_end
tag @s[type=minecart,tag=delay_west_end] remove delay_west
tag @s[tag=delay_west_end,type=minecart,scores={ftcarttimer=0}] remove delay_west_end
execute as @s[tag=delay_west_end,type=minecart] run data merge entity @s {Motion:[-0.25d,0d,0d]}
tag @s[tag=delay_west_end,type=minecart,nbt={Invulnerable:0b}] add already_departed
tag @s[type=minecart,tag=delay_west_end,nbt={Invulnerable:0b}] remove psd_mode

# subway control loop function (north)
execute as @s[tag=delay_north,type=minecart] run data merge entity @s {Motion:[0d,0d,0d]}
tag @s[tag=delay_north,type=minecart,scores={ftcarttimer=1},nbt={Motion:[0d,0d,0d]}] add delay_north_end
tag @s[tag=delay_north_end,type=minecart] remove delay_north
tag @s[tag=delay_north_end,type=minecart,scores={ftcarttimer=0}] remove delay_north_end
execute as @s[tag=delay_north_end,type=minecart] run data merge entity @s {Motion:[0d,0d,-0.25d]}
tag @s[tag=delay_north_end,type=minecart,nbt={Invulnerable:0b}] add already_departed
tag @s[type=minecart,tag=delay_north_end,nbt={Invulnerable:0b}] remove psd_mode

# # subway departure sound loop function (FTMC Lines)
# tag @s[tag=sfx_ftmc,type=minecart,scores={ftcarttimer=50}] add delay_bell_3
# tag @s[tag=sfx_ftmc,type=minecart,scores={ftcarttimer=44}] add delay_bell_1
# tag @s[tag=sfx_ftmc,type=minecart,scores={ftcarttimer=30}] add delay_bell_3
# tag @s[tag=sfx_ftmc,type=minecart,scores={ftcarttimer=24}] add delay_bell_1
# execute as @s[tag=delay_bell_3,type=minecart] at @s positioned ~ ~ ~ run playsound minecraft:block.note.bell block @a ~ ~ ~ 1 0.891
# execute as @s[tag=delay_bell_1,type=minecart] at @s positioned ~ ~ ~ run playsound minecraft:block.note.bell block @a ~ ~ ~ 1 0.707
# tag @s[type=minecart,tag=delay_bell_3] remove delay_bell_3
# tag @s[type=minecart,tag=delay_bell_1] remove delay_bell_1
# # SFX destructor
# tag @s[tag=sfx_ftmc,type=minecart,scores={ftcarttimer=5}] remove sfx_ftmc