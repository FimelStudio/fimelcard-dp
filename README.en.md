# Fimel Card 26.1-26.1.1-26.1.2

[简体中文](README.md) | [English](README.en.md)| [日本語](README.ja.md)

A multiplayer card and board game datapack for Minecraft Java 26.1-26.1.1-26.1.2. Created by **歪浪Ylong, 水晶Cesmos and 橙子炒面包 (Fimel Studio)**.

[Download datapack and resource pack](https://studiofimel.com/works/fimel-card) · [Documentation](https://github.com/FimelStudio/fimelcard-dp/blob/26.1-26.1.1-26.1.2/docs/README.md) · [Datapack repository](https://github.com/FimelStudio/fimelcard-dp) · [Resource pack repository](https://github.com/FimelStudio/fimelcard-rp)

All 24 games support Simplified Chinese, English (US) and Japanese. With the matching resource pack installed, in-game text follows each player's client language settings. Players at the same table can use different languages. Contributions to translate the project into more languages are welcome.

Q, F, Shift, and mouse buttons in this README refer to the default controls. In-game control hints display each player's actual key bindings.

## Installation and Preparation

1. Put `fimelcard-datapack` in your world's `datapacks` directory. Its `pack.mcmeta` must be directly inside the pack's root folder.
2. Every player must put the matching `fimelcard-resourcepack` in their client's `resourcepacks` directory and enable it.
3. Enter the world and run `/reload`. After updating the resource pack, press `F3+T`.
4. Clear the hotbar slots and offhand required by your game's rules. If unsure, clear all nine hotbar slots and your offhand. Creating/removing tables and debugging require command permission; normal gameplay permissions are listed below.
5. Keep the gamerules `minecraft:max_command_sequence_length` and `minecraft:max_command_forks` at their default value of `65536`. Lower values may prevent some games from running correctly.

The required [text animation library](https://space.bilibili.com/648638421), [BetterTitle](https://github.com/Huoyuyuyu/BetterTitle), and [SK Firework](https://space.bilibili.com/1546917549) components are bundled. No separate dependency datapacks are needed.

Table themes use furniture from the 16bit team's [NyaaWork collection](https://space.bilibili.com/2907002). Only the models used by this project are included; the original assets belong to their creators.

## Compatibility

The following applies to Minecraft Java 26.1-26.1.1-26.1.2. Fabric and Sodium compatibility was tested by the authors.

| Environment | Compatibility |
| --- | --- |
| Vanilla | Target environment; no extra mods required |
| Fabric | Tested |
| Sodium | Tested |
| Forge | Expected to work |
| OptiFine | Expected to work |

Some mods bundle datapacks that override content in the `minecraft` namespace. These may conflict with this pack and cause loading problems. After removing conflicting mods, run the uninstall function described below, then run `/reload` to reinstall this pack.

Shader packs and resource pack combinations that override fonts or text shaders need separate testing.

## Creating and Removing Tables

Run a creation command in an open area. Your execution height determines the tabletop block layer.

**The minimum table-placement check is six blocks**, measured from the command's execution position to an existing table's center, not between table edges. A four-seat table occupies **5x5 blocks** including chairs; an eight-seat table occupies **6x6**. For two eight-seat tables side by side at the same height with a one-block aisle, use at least **seven blocks between centers**. New tables snap to the block grid; use their final center positions when planning placement.

```mcfunction
# Four seats: 3x3 tabletop, 5x5 footprint including chairs
/function cardtable:admin/create

# Eight seats: 4x4 tabletop, 6x6 footprint including chairs
/function cardtable:admin/create8

# Remove the nearest table's session, chairs, and interactions within eight blocks
/function cardtable:admin/remove
```

Removing a table aborts its game but leaves the block tabletop. Themed tables first return to the default wooden table. Remove any remaining blocks yourself if desired.

To register an existing tabletop without changing its blocks, stand on the center block of a 3x3 tabletop for four seats, or at the central intersection of a 4x4 tabletop for eight seats:

```mcfunction
/function cardtable:admin/create_safe
/function cardtable:admin/create8_safe
```

Click an empty chair to sit, then use the central menu to choose a game, adjust settings, and start. How to Play at the table edge is always available. Sneak in the lobby to leave the table. Leaving your seat during a game retains your participation; click your original chair to sit down again. Click End Game to start a vote to end the match early; progress is shown in chat.

The game picker shows six icons per row. Use the two text rows at the top to filter by **All / Cooperative / Competitive** and **All / 1–8 players**. Clicking an option refreshes your own window immediately; selected options are bold gold. Both filters reset to All whenever you reopen the picker. Player counts include supported bot-filled modes; four-seat tables cannot match 5–8 human players. Filtering does not change the selected game or its settings.

Game settings use a single page of text options. Click to apply changes immediately; use plus/minus for numbers. Below Table Theme, adjust the **seat count** while in the lobby. Four/eight seats are enabled by default. Keep at least the game's minimum seats and enough for seated players; occupied chairs are retained. If only one chair remains along a side of an eight-seat table, it centers automatically. Switching games enables enough seats for the new game's minimum.

**If a participant disconnects, the whole table pauses until all required players return. There is no timeout ending.** In Sanguosha, defeated players remain as spectators, and their disconnection does not pause the match. Actions, clocks, bots, and dealing freeze during a pause. A table vote or administrator abort can end the paused game. If the match ends while a player is offline, their old items, role, and tags are cleared when they return.

## Games

Four-seat tables hold at most four players; use an eight-seat table for larger groups. Dou Dizhu can fill empty places with bots. Chess, Xiangqi, Gomoku, Go, and Aeroplane Chess support solo play against a computer. Aeroplane Chess can disable bot fill; it then requires at least two humans. Table creation/removal, debugging, and administrator aborts require operator permission (OP). Normal gameplay permissions are listed here.

| Game and manual | Players | Gameplay permission | Overview |
| --- | --- | --- | --- |
| [Fast Card](docs/releases/rules/01-Fast%20Card.md) | 4 | No OP needed | Pass cards and race to press the button with a scoring combination |
| [Liar's Hold'em](docs/releases/rules/02-赌命德州扑克.md) | 2-8 | No OP needed | Call, exchange cards, and go all-in; losers face the revolver |
| [Hanabi](docs/releases/rules/03-花火.md) | 2-5 | No OP needed | See others' hands and cooperate through clues to complete fireworks |
| [Abracada...What?](docs/releases/rules/04-出包魔法师.md) | 2-5 | No OP needed | Deduce your hidden spell stones and cast spells to score |
| [Bluff Master](docs/releases/rules/05-瞎掰王.md) | 3-8 | No OP needed | Improvise answers and distinguish truth from bluffs |
| [Decrypto](docs/releases/rules/06-谍报风云.md) | 3-8 | Book mode: no OP; dialog text submission: Encryptor needs OP | Simultaneous encryption and code guessing, with separate phase time limits |
| [Critical Point](docs/releases/rules/07-临界点.md) | 3-6 | No OP needed | Hidden roles, secret card choices, and a final vote |
| [Off-Topic Answers](docs/releases/rules/08-问非所答.md) | 2-8 | Book mode: no OP; dialog text submission: answerer needs OP | Infer the correct question from other players' answers and rank candidates |
| [Skull](docs/releases/rules/09-骷髅牌.md) | 2-6 | No OP needed | Place discs secretly, bid, and reveal while avoiding Skulls |
| [Dou Dizhu](docs/releases/rules/10-斗地主.md) | 1-4 / 8; Classic may include bots | No OP needed | Bid for landlord, play combinations, and accumulate scores over multiple hands |
| [UNO](docs/releases/rules/11-UNO.md) | 2-8 | No OP needed | HUD hand and single-card selection; match colors or symbols to go out first |
| [Chess](docs/releases/rules/12-国际象棋.md) | 1-2 | No OP needed | Three computer levels or human play, with direct moves, hints, sides, clocks, and colors |
| [Xiangqi](docs/releases/rules/13-中国象棋.md) | 1-2 | No OP needed | Standard or Covered Chess, three computer levels, move hints, clocks, undos, and colors |
| [Gomoku](docs/releases/rules/14-五子棋.md) | 1-2 | No OP needed | Freestyle five-in-a-row on 13/15/19 grids; no forbidden moves, with bots, clocks, and undos |
| [Aeroplane Chess](docs/releases/rules/15-飞行棋.md) | 1-4 | No OP needed | Four colors and four planes each, animated dice and flight, jumps, captures, bots, and variants |
| [Avalon](docs/releases/rules/16-阿瓦隆.md) | 5-8 | No OP needed | Hidden roles, team votes, secret quests, and Merlin's assassination; eight-seat table required |
| [Love Letter](docs/releases/rules/17-情书.md) | 2-6 | No OP needed | 21 role cards; draw one, play one, deduce, protect, eliminate, and earn favor over rounds |
| [Guandan](docs/releases/rules/18-掼蛋.md) | 1-4; bots fill to four | No OP needed | Two-deck partnership climbing, wild cards, tribute/return, exemptions, and progression through A |
| [ito](docs/releases/rules/19-命悬一线.md) | 2-8 | Book mode: no OP; dialog text submission: submitting player needs OP | Spider Web cooperative levels or Red Thread pairing, with 140 themes; under development/testing |
| [Go](docs/releases/rules/20-围棋.md) | 1-2 | No OP needed | 13/15/19 grids, basic computer play, captures, superko, area estimates, scoring confirmation, and review |
| [CATAN](docs/releases/rules/21-卡坦岛.md) | 2-4 | No OP needed | Dice production, player/harbor trading, roads, settlements, and development cards; reach 10 points on your turn |
| [Splendor](docs/releases/rules/22-璀璨宝石.md) | 2-4 | No OP needed | Collect gems, reserve/buy developments, gain bonuses and nobles; 15 points triggers an equal-turn final round |
| [Magical Athlete](docs/releases/rules/23-胡闹运动会.md) | 2-6 | No OP needed | Draft unusual racers, roll, and resolve ability chains on two tracks; highest four-race total wins |
| [Sanguosha](docs/releases/rules/24-三国杀.md) | Identity: 5–8; teams: 2/4/6/8; Landlord: 3 | No OP needed | 45 classic heroes, 160 standard and maneuver cards; Q to play, F to end the play phase; commander/vanguard 3v3 and three-player Landlord with bidding |

**Every game is playable without OP under its default settings.** Decrypto, Off-Topic Answers, and ito default to Book mode. Switching to dialog-based free-text input requires the submitting player to have OP. Chess and Xiangqi assign sides by seat by default; White/Red moves first.

## Uninstalling and Reinstalling

Use the uninstall function to clean up when you no longer want to use this pack, or encounter loading problems or a game state you cannot recover from.

Before uninstalling, load the chunks containing tables. An administrator can then run:

```mcfunction
/function cardtable:admin/uninstall
```

This ends games at all loaded tables, unseats online players, removes project items and interfaces, deletes loaded functional entities across dimensions, cancels scheduled project functions, clears game/bundled-library storage, and finally removes project scoreboard objectives. Cleanup is spread across ticks. **Wait for the Uninstall Complete chat message before removing the datapack.** Only force-loaded chunks recorded as added by this project are released; pre-existing force-loads, external datapack state, and ordinary player items are retained. Themed tables return to wood; tabletop blocks and player builds remain.

Vanilla functions cannot directly edit offline players' inventories or tags, or remove entities in unloaded chunks. These are outside the scope of cleanup. Leftover items and tags do not prevent normal play and can be removed manually when players return.

The command does not delete the datapack ZIP or folder itself. After cleanup finishes, you can remove it from `datapacks` and run `/reload`. If the files remain, running `/reload` reinstalls the pack.

To reinstall later, put the datapack back and run `/reload` for a fresh installation, then create tables. The resource pack can still be used. Developers adding games or resources should run `python tools/build_uninstall.py` last to refresh the cleanup manifest and entry guards.

The [changelog](docs/releases/更新日志.md) and [release description](docs/releases/发布页正文.md) also cover uninstalling.

## Debugging and In-Game Command Templates

Run these from player chat with the appropriate permissions. Aborting a nearby game does not require a table ID:

```mcfunction
# Abort the nearest Dou Dizhu match within eight blocks; keep its table
/function doudizhu:admin/abort
```

Every listed game supports `/function <namespace>:admin/abort`; for example, Avalon uses `/function avalon:admin/abort`. Find namespaces in the [documentation index](docs/README.md). The command affects only the nearest matching game within eight blocks in the same dimension. Individual game manuals provide complete templates.

For a specific table, first query your table ID:

```mcfunction
/scoreboard players get @s ct_id
```

Replace `1` below with that ID to query its game or abort it precisely. `game/abort` is an internal entry point executed as the table controller:

```mcfunction
/scoreboard players get @e[type=minecraft:marker,tag=ct.controller,scores={ct_id=1},limit=1] ct_game

# Abort this table's Dou Dizhu match; replace the namespace/game ID for other games
/execute as @e[type=minecraft:marker,tag=ct.controller,scores={ct_id=1,ct_game=10,ct_state=1},limit=1] at @s run function doudizhu:game/abort
```

Game IDs and namespaces are in the [documentation index](docs/README.md); available commands are in each manual. Controller commands require the table's dimension and loaded chunk. `/trigger` works only in phases where the game enables it; see the relevant manual for parameters.

```mcfunction
# Start receiving debug logs / stop receiving them
/tag @s add ct.debug
/tag @s remove ct.debug

# Send a test log
/function cardtable:log {text:"Table log test"}
```

Only players tagged `ct.debug` receive logs; sitting down does not enable them. When reporting a stuck table, include the game, table ID, phase, and logs. For missing seats, try `/reload`; if play still cannot resume, use that game's abort command.

See [Tables and Interaction](docs/牌桌与互动.md) for themes, emotes, voices, and bundled libraries, and the [game integration guide](docs/新卡牌游戏接入规范.md) for development.

## License

Free play, use, modification, and sharing are allowed. Modifications and redistribution must retain author credits, identify an original repository or release page, and preserve the license notice. Selling the pack or directly charging for gameplay is prohibited; ordinary file-host sharing, platform advertising, and revenue sharing are allowed. See the [license](LICENSE.md). Separately identified third-party material keeps its original license.
