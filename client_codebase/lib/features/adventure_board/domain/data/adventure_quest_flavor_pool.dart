class QuestFlavor {
  const QuestFlavor({required this.name, required this.description});

  final String name;
  final String description;
}

abstract class AdventureQuestFlavorPool {
  static const List<QuestFlavor> all = [
    QuestFlavor(
      name: 'The Dripping Grotto',
      description:
          'Water drips from the ceiling in a steady rhythm. '
          'Something down here drips back.',
    ),
    QuestFlavor(
      name: 'Echoing Depths',
      description:
          'Every footstep returns threefold. '
          'Not all the echoes sound like yours.',
    ),
    QuestFlavor(
      name: 'Gloomstone Cavern',
      description:
          'The rocks here glow faintly when no one is looking. '
          'Locals stopped mining years ago.',
    ),
    QuestFlavor(
      name: 'The Hollow Below',
      description:
          'A sinkhole opened behind the tavern last week. '
          'The barkeep says it growls at night.',
    ),
    QuestFlavor(
      name: 'Fungal Labyrinth',
      description:
          'Mushrooms the size of trees line the tunnels. '
          'Some of them move when you blink.',
    ),
    QuestFlavor(
      name: 'Obsidian Gullet',
      description:
          'Black glass walls reflect a version of you '
          'that is always one step behind.',
    ),
    QuestFlavor(
      name: 'The Sunken Cistern',
      description:
          'An old water reservoir beneath the city. '
          'The water is gone but something stayed.',
    ),
    QuestFlavor(
      name: 'Crystal Vein Mine',
      description:
          'Miners found crystals that hum in harmony. '
          'Then the crystals found the miners.',
    ),
    QuestFlavor(
      name: 'Wormtunnel Passage',
      description:
          'These tunnels were not carved by tools. '
          'Whatever made them may still be enlarging the network.',
    ),
    QuestFlavor(
      name: 'The Whispering Shaft',
      description:
          'An abandoned mineshaft that whispers secrets. '
          'Most of them are rude.',
    ),

    QuestFlavor(
      name: 'Overgrown Colosseum',
      description:
          'Vines have claimed the old arena. '
          'The audience seats are never quite empty.',
    ),
    QuestFlavor(
      name: 'The Cracked Spire',
      description:
          'A wizard tower split clean in half by unknown magic. '
          'Both halves still argue about ownership.',
    ),
    QuestFlavor(
      name: 'Sunken Amphitheater',
      description:
          'Half-submerged stone seats surround a flooded stage. '
          'The show, apparently, must go on.',
    ),
    QuestFlavor(
      name: 'Temple of Forgotten Names',
      description:
          'Every inscription on the walls has been scratched out. '
          'Someone really did not want to be remembered.',
    ),
    QuestFlavor(
      name: 'The Tilted Library',
      description:
          'An entire library sank at a forty-five degree angle. '
          'The books are upset about it.',
    ),
    QuestFlavor(
      name: 'Mossy Aqueduct',
      description:
          'The old aqueduct still carries water to nowhere. '
          'Occasionally it carries other things too.',
    ),
    QuestFlavor(
      name: 'Rusted Gatehouse',
      description:
          'The gate is rusted open. Whatever it was keeping in '
          'left a long time ago. Probably.',
    ),
    QuestFlavor(
      name: 'Shattered Observatory',
      description:
          'The telescope is broken but something up there '
          'is definitely looking back.',
    ),
    QuestFlavor(
      name: 'The Fallen Colossus',
      description:
          'A massive stone statue lies face-down in the valley. '
          'Its eyes still follow passersby.',
    ),
    QuestFlavor(
      name: 'Flooded Catacombs',
      description:
          'Knee-deep water and floating candles. '
          'Nobody lit the candles.',
    ),

    QuestFlavor(
      name: 'The Tangled Thicket',
      description:
          'The path in is easy to find. '
          'The path out has never been found.',
    ),
    QuestFlavor(
      name: 'Ironbark Hollow',
      description:
          'Trees with bark harder than steel grow in a perfect circle. '
          'Nothing grows inside the circle.',
    ),
    QuestFlavor(
      name: 'Mistwood Clearing',
      description:
          'A clearing that is always foggy regardless of weather. '
          'Compasses spin here.',
    ),
    QuestFlavor(
      name: 'The Laughing Grove',
      description:
          'Wind through these trees sounds like giggling. '
          'There is no wind today.',
    ),
    QuestFlavor(
      name: 'Thornwall Pass',
      description:
          'A corridor of thorns so dense that even light '
          'has to squeeze through sideways.',
    ),
    QuestFlavor(
      name: 'Petrified Orchard',
      description:
          'Every tree here turned to stone centuries ago. '
          'The fruit still looks edible, but do not.',
    ),
    QuestFlavor(
      name: 'Moonpetal Glade',
      description:
          'Flowers that only bloom under moonlight fill this meadow. '
          'Something trampled half of them recently.',
    ),
    QuestFlavor(
      name: 'The Rootway',
      description:
          'Giant roots form natural bridges over a dark ravine. '
          'They occasionally rearrange themselves.',
    ),
    QuestFlavor(
      name: 'Silkweb Canopy',
      description:
          'Webs the size of sails stretch between the treetops. '
          'They vibrate like something just arrived.',
    ),
    QuestFlavor(
      name: 'Charred Timberland',
      description:
          'A forest that burned but refused to fall. '
          'The ash is warm to the touch.',
    ),

    QuestFlavor(
      name: 'Bogmire Crossing',
      description:
          'The bridge across the bog is mostly intact. '
          'The bog is entirely hostile.',
    ),
    QuestFlavor(
      name: 'The Sulfur Marsh',
      description:
          'Smells terrible. Bubbles rise from the muck '
          'in patterns too regular to be natural.',
    ),
    QuestFlavor(
      name: 'Lantern Fen',
      description:
          'Ghostly lights drift above the wetland at dusk. '
          'Following them is inadvisable but traditional.',
    ),
    QuestFlavor(
      name: 'Rothollow Swamp',
      description:
          'Dead trees lean at odd angles like a crowd '
          'frozen mid-conversation.',
    ),
    QuestFlavor(
      name: 'The Peat Maze',
      description:
          'Walls of compressed earth form a shifting labyrinth. '
          'It rearranges when it rains.',
    ),

    QuestFlavor(
      name: 'Windshear Ridge',
      description:
          'The wind up here can knock over a cart. '
          'Something uses that to its advantage.',
    ),
    QuestFlavor(
      name: 'The Frozen Ledge',
      description:
          'Ice covers every surface. '
          'Claw marks suggest the ice came second.',
    ),
    QuestFlavor(
      name: 'Thunderpeak Trail',
      description:
          'Lightning strikes the summit daily at noon. '
          'Whatever lives up there does not mind.',
    ),
    QuestFlavor(
      name: 'Goat Trail Ambush',
      description:
          'A narrow mountain path where only goats dare tread. '
          'The goats have been suspiciously absent lately.',
    ),
    QuestFlavor(
      name: 'Skybreak Plateau',
      description:
          'The clouds part around this flat mountaintop '
          'as if avoiding it on purpose.',
    ),
    QuestFlavor(
      name: 'The Howling Pass',
      description:
          'A mountain pass known for eerie howling winds. '
          'The wind stopped last Tuesday. The howling did not.',
    ),

    QuestFlavor(
      name: 'Sandswirl Basin',
      description:
          'A bowl-shaped depression where sand moves in circles. '
          'Coins tossed in do not come back.',
    ),
    QuestFlavor(
      name: 'The Glass Flats',
      description:
          'Lightning fused the sand into a mirror-smooth floor. '
          'Your reflection arrives late.',
    ),
    QuestFlavor(
      name: 'Bleached Bone Canyon',
      description:
          'White cliffs that look like ribs from above. '
          'Geologists insist they are just rocks.',
    ),
    QuestFlavor(
      name: 'Mirage Outpost',
      description:
          'An abandoned desert fort that appears and disappears '
          'with the heat shimmer. The loot is real though.',
    ),
    QuestFlavor(
      name: 'Scorchmark Dunes',
      description:
          'Something burned a perfect line across the dunes. '
          'The sand on either side is different colors.',
    ),
    QuestFlavor(
      name: 'Dustdevil Alley',
      description:
          'A narrow canyon where small tornadoes form without warning. '
          'They seem curious about visitors.',
    ),

    QuestFlavor(
      name: 'Tidewreck Cove',
      description:
          'Ships keep washing ashore here with no crew aboard. '
          'The cargo holds are always scratched from the inside.',
    ),
    QuestFlavor(
      name: 'The Salt Flats',
      description:
          'A vast white expanse that crunches underfoot. '
          'Footprints appear ahead of you sometimes.',
    ),
    QuestFlavor(
      name: 'Coral Throne Reef',
      description:
          'Low tide reveals a throne-shaped coral formation. '
          'High tide reveals it is occupied.',
    ),
    QuestFlavor(
      name: 'Smuggler Grotto',
      description:
          'A sea cave full of crates marked with symbols '
          'no merchant guild recognizes.',
    ),
    QuestFlavor(
      name: 'Barnacle Bay',
      description:
          'Everything here is covered in barnacles. '
          'The barnacles are covered in smaller barnacles.',
    ),

    QuestFlavor(
      name: 'The Abandoned Mill',
      description:
          'The waterwheel still turns despite the river '
          'drying up a decade ago.',
    ),
    QuestFlavor(
      name: 'Crooked Market',
      description:
          'A bazaar that only appears on moonless nights. '
          'The prices are suspiciously reasonable.',
    ),
    QuestFlavor(
      name: 'Clocktower Ruins',
      description:
          'The clock stopped at midnight and refuses all repair. '
          'It chimes anyway.',
    ),
    QuestFlavor(
      name: 'The Sinking Inn',
      description:
          'An inn slowly being swallowed by the earth. '
          'The cellar keeps getting new floors.',
    ),
    QuestFlavor(
      name: 'Watchtower Omega',
      description:
          'The last watchtower in a chain of twenty. '
          'Nobody remembers what they were watching for.',
    ),
    QuestFlavor(
      name: 'Brewery Basement',
      description:
          'Something got into the ale supply. '
          'The ale is fighting back.',
    ),
    QuestFlavor(
      name: 'Collapsed Warehouse',
      description:
          'The roof caved in but the inventory is still moving. '
          'The manifest does not list anything alive.',
    ),
    QuestFlavor(
      name: 'The Locked Garden',
      description:
          'A walled garden with no entrance. '
          'The flowers inside wave at passersby.',
    ),

    QuestFlavor(
      name: 'The Bone Orchard',
      description:
          'Trees made of fused bone grow in neat rows. '
          'Someone has been watering them.',
    ),
    QuestFlavor(
      name: 'Candlelit Crypt',
      description:
          'Hundreds of candles burn in the burial halls. '
          'They never go out and nobody refills them.',
    ),
    QuestFlavor(
      name: 'Hollowgrave Yard',
      description:
          'All the graves here are empty. '
          'The groundskeeper says that is normal.',
    ),
    QuestFlavor(
      name: 'The Weeping Cellar',
      description:
          'Walls that are perpetually damp. '
          'The puddles are warm.',
    ),
    QuestFlavor(
      name: 'Ashveil Cemetery',
      description:
          'Ash falls like snow year-round. '
          "The headstones have tomorrow's date.",
    ),
    QuestFlavor(
      name: "Mourner's Bridge",
      description:
          'A stone bridge over a chasm that echoes with faint sobbing. '
          'The acoustics are perfectly natural. Probably.',
    ),
    QuestFlavor(
      name: 'The Pale Corridor',
      description:
          'A hallway that is always cold and always straight '
          'but somehow takes an hour to walk.',
    ),

    QuestFlavor(
      name: 'Runestone Circle',
      description:
          'Twelve stones etched with runes that rearrange nightly. '
          'Last night they spelled "sorry."',
    ),
    QuestFlavor(
      name: 'The Inverted Tower',
      description:
          'A tower that grows downward into the earth. '
          'The front door is at the bottom.',
    ),
    QuestFlavor(
      name: 'Alchemy Row',
      description:
          'An alley of abandoned potion shops. '
          'The puddles are still the wrong color.',
    ),
    QuestFlavor(
      name: 'The Unfinished Portal',
      description:
          'A half-built magical gateway. Something is already '
          'coming through the half that works.',
    ),
    QuestFlavor(
      name: 'Arcane Junkyard',
      description:
          'Broken wands, cracked orbs, and failed experiments. '
          'Some of them are failing more actively than others.',
    ),
    QuestFlavor(
      name: 'Hexed Crossroads',
      description:
          'Four roads meet at a junction marked "do not stop." '
          'Good advice, honestly.',
    ),
    QuestFlavor(
      name: 'The Flickering Room',
      description:
          'A room that exists only every other second. '
          'Timing is everything.',
    ),

    QuestFlavor(
      name: 'Emberpit Caldera',
      description:
          'A dormant volcano with a warm orange glow at the bottom. '
          'Dormant is doing a lot of heavy lifting in that sentence.',
    ),
    QuestFlavor(
      name: 'The Slag Heap',
      description:
          'Mountains of discarded forge material that still smolder. '
          'They shift when the wind blows.',
    ),
    QuestFlavor(
      name: 'Cinderfall Cavern',
      description:
          'Embers drift from the ceiling like glowing snow. '
          'The floor is suspiciously soft.',
    ),
    QuestFlavor(
      name: 'Magma Spillway',
      description:
          'An old dwarven drainage channel for excess lava. '
          'The "off" valve appears to be missing.',
    ),

    QuestFlavor(
      name: 'Frostbitten Outpost',
      description:
          'A frozen guard post at the edge of the tundra. '
          'The last patrol log entry just says "cold."',
    ),
    QuestFlavor(
      name: 'The Ice Shelf',
      description:
          'A glacier with tunnels carved into its face. '
          'The tunnels are warm, which is concerning.',
    ),
    QuestFlavor(
      name: 'Snowdrift Hollow',
      description:
          'A depression in the snow that is deeper than it should be. '
          'Much deeper.',
    ),
    QuestFlavor(
      name: 'Frozen Fountain Plaza',
      description:
          'A town square where the fountain froze mid-splash. '
          'The ice is spreading outward.',
    ),

    QuestFlavor(
      name: 'The Upside-Down Well',
      description:
          'A well that goes up instead of down. '
          'Dropping a coin in takes several minutes.',
    ),
    QuestFlavor(
      name: 'Sock Goblin Market',
      description:
          'Where all the missing socks end up, apparently. '
          'They are being used as currency.',
    ),
    QuestFlavor(
      name: 'The Perpetual Staircase',
      description:
          'A staircase that goes neither up nor down '
          'yet you arrive somewhere else entirely.',
    ),
    QuestFlavor(
      name: 'Cheese Vault',
      description:
          'A dungeon that smells aggressively of aged cheddar. '
          'Nobody built a cheese vault here. And yet.',
    ),
    QuestFlavor(
      name: 'The Yawning Chasm',
      description:
          'A bottomless pit that makes a yawning sound '
          'every few minutes. It seems bored.',
    ),
    QuestFlavor(
      name: 'Pillow Fort Summit',
      description:
          'An impossible fortress of cushions atop a hill. '
          'Structural engineering weeps.',
    ),
    QuestFlavor(
      name: 'The Backward Forest',
      description:
          'All the trees grow with roots in the air. '
          'The birds walk. The squirrels swim.',
    ),
    QuestFlavor(
      name: 'Infinite Corridor',
      description:
          'A hallway with doors on both sides. '
          'Every door opens to the same hallway.',
    ),
    QuestFlavor(
      name: 'Snoring Cavern',
      description:
          'The cave walls rhythmically expand and contract. '
          'Best not to think about it.',
    ),
    QuestFlavor(
      name: 'The Polite Dungeon',
      description:
          'A dungeon with "please wipe your feet" '
          'engraved above the entrance.',
    ),

    QuestFlavor(
      name: 'Windmill Hill',
      description:
          'Four windmills that turn against the wind. '
          'The flour they produce glows in the dark.',
    ),
    QuestFlavor(
      name: 'The Iron Bog',
      description:
          'Rusted metal pokes out of the mud everywhere. '
          'Some pieces are still warm.',
    ),
    QuestFlavor(
      name: 'Owl Post Ruins',
      description:
          'An old message relay station. The owls are gone '
          'but letters still arrive daily.',
    ),
    QuestFlavor(
      name: 'Quarantine Pier',
      description:
          'A dock with a faded warning sign. '
          'The quarantine ended. The reason for it did not.',
    ),
    QuestFlavor(
      name: 'The Foghorn Lighthouse',
      description:
          'A lighthouse whose horn sounds underwater. '
          'Something always answers.',
    ),
    QuestFlavor(
      name: 'Painted Canyon',
      description:
          'Canyon walls splashed with vivid colors by unknown hands. '
          'The paintings are different every visit.',
    ),
    QuestFlavor(
      name: 'Hollow Stump Camp',
      description:
          'A tree stump large enough to live in. '
          'Someone already does.',
    ),
    QuestFlavor(
      name: 'Bellchime Pass',
      description:
          'Hundreds of tiny bells hang from ropes across the canyon. '
          'They ring in sequence, like a warning.',
    ),
    QuestFlavor(
      name: 'The Damp Cellar',
      description:
          'Just a damp cellar under an unremarkable house. '
          'The cellar is three times larger than the house.',
    ),
    QuestFlavor(
      name: 'Forgotten Pavilion',
      description:
          'A once-grand party tent in the middle of nowhere. '
          'The tables are still set.',
    ),
  ];
}
