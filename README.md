# mc-datapack-travel-origins
Minecraft Datapack "Travel Origins for Neo Origins"

See full description on Modrinth:
https://modrinth.com/datapack/travel-origins

The source code is available on GitHub:
https://github.com/son0fether/mc-datapack-travel-origins

I've made this so that people can have fun.
I'm not really aiming for fame or anything.
The code is all under MIT license.
Go nuts copying this.
Some credit would be nice, but if people are having fun, that's the main thing.
- son0fether


# Configuration Options

## Entity_Type Tags

Obviously there are a lot of mods with additional mobs, some of which would be appropriate for the entity_type tags below.
I haven't added any modded entities yet, but I'll update here when I do.


### Entity_Type Tag: Nosferatu Vampire's Blood Drain

Nosferatu Vampires can drain blood from non-undead mobs.

There is one other exclusion, allays, which have natural regeneration at a fast rate.
It simply seemed too powerful to be able to drain hp from something that recovered hp so quickly.

These entities are identified by a tag: #t_origins:vampire_no_drain

Any modded non-undead entity with fast hp regen would probably be appropriate to block, but that should be rare.


### Entity_Type Tag: Nosferatu Vampire's Hypnosis

Nosferatu Vampires can hypnotize "human-like" entities, giving them Slow and Weakness.
These entities also provide a better amount of blood when drained (5 per point of damage vs 2 per point of damage).

These entities are identified by a tag: #t_origins:vampire_can_hypnotize

Any modded entity that's similar to a villager, illager, or piglin would be appropriate.
Anything that wears clothes, talks or uses tools and isn't too mystic or too powerful would seem right.
Good examples for "too mystic" and "too powerful" would be Siren and Cyclops respectively from Ice and Fire.


### Adding Mobs to Entity_Type Tags

Feel free to add entities yourself, using a local data pack.
Copy the json file from data/t_origins/tags/entity_type/ into your own data pack at the same location.
Remove the initial entries and add the ids or tags of the additional entities.

If you're not familiar with making data packs, just copy this one and delete everything but that file and the folders to it.
Put it in the /datapacks folder and then pick go to the menu option for Resource Packs or whatever and choose it.

You can also file a pull request to this pack (apologies if I don't notice) or put up a compat data pack.

If you're making a modpack, I recommend the Global Packs mod for forcing the loading of specific datapacks.


## Item Tags

Similarly, there are plenty of mods that add items.
I haven't added any modded item yet, but I'll update here when I do.


### Item Tags: Elf Swordmage's Hop Back and Apex Damage

The Elf Swordmage's hop back ability is condiitoned on 'holding a melee weapon'.
So is the +2 damage at Apex evolution.

These items are identified by a tag: #t_origins:elf_sword_melee_weapon

There is also a tag to exclude items if needed: #t_origins:elf_sword_melee_weapon_exclude

The apex +2 damage and the skill key trigger for the hop back don't check the exclude tag, just the right-click hop.

There are a few broad tags included, such as '#c:/tools/melee_weapon' and 'minecraft:swords'.
Add additional items to that tag as needed.

If there's a weapon where the hop back clashes with a right-click ability, use the exclude tag to block an item that's in that tag.
You can also simply toggle the ability off.


### Item Tags: Elf Swordmage's Hop Back and Apex Damage

The Elf Swordmage's hop back ability is condiitoned on 'not holding a shield'.

These items are identified by a tag: #t_origins:elf_sword_hop_prevent

There is also a tag to exclude items if needed: #t_origins:elf_sword_hop_prevent_exclude


### Adding Mobs to Item Tags

See the entity_type tags instructions above.
Copy the json file from data/t_origins/tags/item/ into your own data pack at the same location.


# Design Choices for Origins

## Ability Choices

These origins are intended for a specific purpose, which is to be used alongside tech, magic, or gear mods.
The difference is subtle.
There are no generic direct damage abilities, no armor restrictions, no phase abilities, and no non-overworld spawns.
Skipping those kinds of powers ensures that most modded gear still has utility and most modded challenges are still meaningful.

This design choice does not make these origins weak or simple.
Instead, their powers are flexible and apply broadly.
For instance, the elf archer's abilities work just as well with modded bows.


## Name Choices

These origins have names that try to avoid clashing with some pre-existing origins, such as "Deep Dwarf" instead of simply "Dwarf".


## Folder Structure

The powers for each origin are separated into their own folders.
The evolution powers are further moved into sub folders.

I recommend this for any modpack creator.


# Special Thanks
A big thank you to [CyberDay1](https://github.com/CyberDay1) for updating the [NeoOrigins](https://modrinth.com/mod/neo-origins) mod quite a lot as I worked on this pack.
I found bugs and also submitted feature requests while working on it, and they were all handled rapidly, usually in a day.

Ongoing list of issues fixed, listed by origin they benefited, in the order I created the origin:

* Werewolf
  * https://github.com/CyberDay1/NeoOrigins/issues/141
    * Bug: model_entity does not honor condition
  * https://github.com/CyberDay1/NeoOrigins/issues/143
    * Bug: multiple entity_glow powers do not work

* Gnome
  * https://github.com/CyberDay1/NeoOrigins/issues/147
    * Bug: Bonemeal only works on grass block
    * (But I had missed the "shape_type": "outline" option for raycast, so that was partly filed in error)
  * https://github.com/CyberDay1/NeoOrigins/issues/148
    * Feature: Way to cancel cost for attempting to bonemeal block that could not take bone meal

* Deep Dwarf
  * https://github.com/CyberDay1/NeoOrigins/issues/149
    * Bug: incomplete change in how movement works from canceling the swim action
  * https://github.com/CyberDay1/NeoOrigins/issues/150
    * Bug: breath_in_fluid air_loss_per_second had math issues
  * https://github.com/CyberDay1/NeoOrigins/issues/151
    * Feature: exposed_to_sky option for checking at eyes rather than feet

* Unicorn
  * https://github.com/CyberDay1/NeoOrigins/issues/146
    * Feature: way for positive area_of_effect to apply to villagers
    * Actually filed while working on Werewolf
  * https://github.com/CyberDay1/NeoOrigins/issues/155
    * Bug: target not available for conditions in several nested contexts
  * https://github.com/CyberDay1/NeoOrigins/issues/156
    * Bug: documentation issue for entity_type

* Obsidian Golem
  * https://github.com/CyberDay1/NeoOrigins/issues/157
    * Feature: submerged_in option for checking at feet rather than eyes (or fluid_height flexibility)

* Vampire Nosferatu
  * https://github.com/CyberDay1/NeoOrigins/issues/158
    * Feature: clear_set, and/or docs for clearing entities (add + delay + remove?)
  * https://github.com/CyberDay1/NeoOrigins/issues/159
    * Bug: delay does not carry bientity data (can't delay + remove_from_set)
  * https://github.com/CyberDay1/NeoOrigins/issues/160
    * Feature request: raycast condition for entities
  * https://github.com/CyberDay1/NeoOrigins/issues/161
    * Bug: cooldown docs aren't accurate for hud_render field, can't translate label
  * https://github.com/CyberDay1/NeoOrigins/issues/162
    * Bug: target_action + set_block does not work
    * Not actually for vampire, just noticed while researching cooldowns
  * https://github.com/CyberDay1/NeoOrigins/issues/163
    * Bug: trigger_cooldown doesn't work on powers other than 'cooldown'
  * https://github.com/CyberDay1/NeoOrigins/issues/165
    * Bug: 'command' doesn't get target as executor in bientity target_condition
  * https://github.com/CyberDay1/NeoOrigins/issues/166
    * Bug: resource bars are obscured by armor bar
  * https://github.com/CyberDay1/NeoOrigins/issues/168
    * Bug: fourth UI dot for impact is not needed / cannot be used
  * https://github.com/CyberDay1/NeoOrigins/issues/169
    * Docs: Item Conditions are in the Actions list
  * https://github.com/CyberDay1/NeoOrigins/issues/171
    * Docs: modify_damage mentions 'fire', should be 'in_fire' and 'on_fire'
  * https://github.com/CyberDay1/NeoOrigins/issues/172
    * Bug: 'heal' doesn't appear to work after canceling death
  * https://github.com/CyberDay1/NeoOrigins/issues/173
    * Feature request: skip totem of undying if death would be canceled, or catch and cancel totem of undying events
  * https://github.com/CyberDay1/NeoOrigins/issues/174
    * Bug: action_on_event + respawn triggers linger after losing power
  * https://github.com/CyberDay1/NeoOrigins/issues/182
    * Bug/feature request: 'origin' condition is only usable on self, unlike 'power' and related

* House Spirit
  * https://github.com/CyberDay1/NeoOrigins/issues/176
    * Bug: Creative flight from granted power doesn't end at revoke
  * https://github.com/CyberDay1/NeoOrigins/issues/177
    * Bug: Revoking a power visually resets keybind cooldowns (but does not actually reset them)
  * https://github.com/CyberDay1/NeoOrigins/issues/178
    * Feature: toggleable: false for creative_flight
  * https://github.com/CyberDay1/NeoOrigins/issues/179
    * Bug: docs for BlockCondition, FluidCondition
  * https://github.com/CyberDay1/NeoOrigins/issues/180
    * Feature request: test block for any fluid
  * https://github.com/CyberDay1/NeoOrigins/issues/181
    * Feature request: close_to_ground

* Basilisk
  * https://github.com/CyberDay1/NeoOrigins/issues/183
    * Bug: Waterlogged blocks cause walk_on_fluid to fail
  * https://github.com/CyberDay1/NeoOrigins/issues/184
    * Bug: stuck if in water with walk_on_fluid

* Elf Swordmage
  * https://github.com/CyberDay1/NeoOrigins/issues/185
    * Bug: powers disabled by 'required_mods' still show as unparsed powers in the origin view
  * https://github.com/CyberDay1/NeoOrigins/issues/186
    * Bug: 'add_velocity' gives less velocity when using a Minecraft keybind

* Snow Sylph
  * https://github.com/CyberDay1/NeoOrigins/issues/191
    * Bug: 'offset' action and condition appear not to work
  * https://github.com/CyberDay1/NeoOrigins/issues/192
    * Bug: (minor) 'climbing' conditon doesn't count in powder snow with leather boots or entity tag
