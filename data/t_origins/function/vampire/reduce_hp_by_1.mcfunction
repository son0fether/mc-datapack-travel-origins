# This function should be executed by the entity to lose hp.
# Requires scoreboard objective t_origins_vampire_health_temp

# Does not work on players, as it relies on writing nbt to an entity.
# This does not trigger damage results.
# use as 'function t_origins:vampire/reduce_hp_by_1'

# https://www.reddit.com/r/MinecraftCommands/comments/oszkcd/how_can_i_lower_the_health_of_a_mob_by_an_exact/
# How to reduce hp of an entity without triggering damage.
# Does not work on players.

# https://github.com/CyberDay1/NeoOrigins/blob/master/docs/actions/effects.md#neooriginsexecute_command
# The action execute_command runs as the targeted entity for target_action, e.g. @s is the entity, not the player.
# This removes the need for 'as [entity selector]'.


# Get the health of the entity
# Stores in a scoreboard value on the entity, not the player
# The 'Health' nbt entry stores the current health of the entity, e.g. 14.0f.
execute store result score @s t_origins_vampire_health_temp run data get entity @s Health
# execute as @e[type=minecraft:villager,limit=1,distance=..5] store result score @s t_origins_vampire_health_temp run data get entity @s Health

# Reduce that scoreboard value by 1
scoreboard players remove @s t_origins_vampire_health_temp 1
# execute as @e[type=minecraft:villager,limit=1,distance=..5] run scoreboard players remove @s t_origins_vampire_health_temp 1

# Write the reduced health back to the entity
execute store result entity @s Health float 1.0 run scoreboard players get @s t_origins_vampire_health_temp
# execute as @e[type=minecraft:villager,limit=1,distance=..5] store result entity @s Health float 1.0 run scoreboard players get @s t_origins_vampire_health_temp


# Temp for experiments
#scoreboard players set @s t_origins_vampire_health_temp 1
#scoreboard players remove @s t_origins_vampire_health_temp 1


