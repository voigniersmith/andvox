# CLAUDE.md — Andvox MVP Development Context

**Last Updated**: 2025-11-24
**Project**: Andvox — PICO-8 Fantasy Sandbox RPG MVP
**Status**: Foundation Phase — Ready to Build

---

## Project Overview

**Andvox** is a 2D sandbox RPG inspired by Terraria, Minecraft, and Magic: The Gathering. Core concept: **the player discovers and brings magic back into the world** through material harvesting, essence extraction, crafting, and ecosystem interaction.

### MVP Scope
Build a complete playable slice demonstrating the full progression cycle:
1. **Arrival** — Player spawns in small surface world
2. **Survival Loop** — Harvest resources (wood, stone)
3. **Discovery** — Extract first essence from special blocks
4. **Crafting** — Build workbench → forge → rune table
5. **Mana Channeling** — Craft runes, store essence
6. **Base Building** — Build shelter with functional structures
7. **Depth Unlock** — Transition to cave layer via mining
8. **World Reaction** — Ecosystem boss spawns when essence balance destabilizes

**Target**: PICO-8 cart (.p8), built from scratch, all 8 stages playable.

---

## Design Document Summary

### Core Architecture: ECS (Entity-Component-System)

**Entities**: Player, Tiles (mutable), Items (dropped), Structures (placed), Environmental Effects

**Components**:
- `Position` — (x, y, depth, layer)
- `TileData` — Type, state, health, material tags
- `Renderable` — Sprite, z-index, alpha, variation
- `Collidable` — Walkable/blocked
- `Essence` — Mana types and densities {fire=0.2, growth=0.1}
- `ResourceDrop` — What entity yields when destroyed
- `Inventory` — Stored resources
- `Structure` — Multi-tile metadata
- `Interactable` — Contextual actions
- `Decay/Stability` — Essence stability tracking

**Systems**:
1. **RenderSystem** — Draw by layer, z-ordering, alpha fades
2. **InputSystem** — Player actions (mine, interact, extract)
3. **MiningSystem** — Tile damage, drops, essence reveal
4. **EssenceSystem** — Extraction, transfer, decay
5. **StructureSystem** — Pattern detection, multi-tile structures
6. **InventorySystem** — Collection, crafting, transfer
7. **LayerSystem** — Surface ↔ Cave transitions, depth rendering
8. **ChunkSystem** — Load/unload regions for performance
9. **EventSystem** — World reactions, ecosystem balance

### World Structure

**Layers**:
- **Surface Layer** — Grass, trees, water (player start)
- **Cave Layer** — Underground minerals, essence deposits
- **Depth Layers** — Each surface tile has N-depth stack (mining goes "into" tiles)

**Tile Storage**:
- Static tiles → 2D arrays per layer
- Mutable tiles → ECS entities
- Each tile coordinate (x, y) points to depth stack: `world[x][y] = [{type:"grass"}, {type:"dirt"}, {type:"stone"}, {type:"ore"}]`

**Essence Data**:
- Stored per-tile in lookup map: `essence_map[x][y][z] = {fire:0.2, growth:0.1}`
- Essence types: fire, growth, aether (expandable)
- Each essence has tags, sources, spread rate, decay rate

### Resource & Essence (Mana) System

**Extraction Flow**:
1. Player interacts with tile (has Essence component)
2. EssenceSystem triggers extraction
3. Essence density reduced, tile state changes (wilted grass, ashen stone)
4. Player collects essence item → stored in Inventory
5. Essence later infused into runes/orbs for reuse

**Essence Storage**:
- `EssenceItem` — Raw mana packet {type="fire", amount=3}
- `Rune/Orb` — Container {capacity=10, affinity="growth"}
- `PlayerInventory` — Holds resources + essences

**Essence Table Schema**:
```lua
essence_table = {
    "fire": {tags={"hot","reactive"}, sources={"coal","lava_rock"}, behavior={spread_rate=0.4, decay=1.0}},
    "growth": {tags={"organic","mutable"}, sources={"grass","tree"}, behavior={spread_rate=0.2, decay=0.5}},
    "aether": {tags={"energetic","unstable"}, sources={"crystal","stormshard"}, behavior={spread_rate=0.6, decay=1.5}}
}
```

### Crafting & Structures

**Crafting**:
- Recipes pull from InventorySystem
- Basic recipes (tools, utility items) don't require mana
- Magical recipes (runes, essence containers) use essence

**Multi-Tile Structures**:
- When components placed near each other, StructureSystem detects patterns
- Patterns collapse into single structure entity with merged behavior
- Example: forge + aether_node → mana_forge (essence stabilization boost)

**Base Building**:
- Players place tiles/structures on surface and cave layers
- Structures can have inventories, UIs, or passive effects (e.g. forge smelts ore → metal)

---

## Implementation Plan

### Phase 1: Foundation (ECS Core + Rendering)
- [ ] Create main.lua entry point
- [ ] Build ECS framework (Entity, Component, System, Query)
- [ ] Create config.lua (constants, essence types, layer definitions)
- [ ] Create world.lua (tile storage, chunk structure, essence maps)
- [ ] Implement RenderSystem (layering, z-ordering, basic visualization)
- [ ] Get basic player sprite and terrain rendering

### Phase 2: Core Loop (Input + Mining + Inventory)
- [ ] Implement InputSystem (player movement, mine action)
- [ ] Implement MiningSystem (tile damage, health tracking, drops)
- [ ] Implement InventorySystem (collection, storage, queries)
- [ ] Test: harvest wood and stone

### Phase 3: Discovery (Essence Extraction)
- [ ] Implement EssenceSystem (extraction, state changes, decay)
- [ ] Create essence visualization (glowing tiles, aura effects)
- [ ] Test: extract essence from special blocks

### Phase 4: Crafting & Magic (Structures + Recipes)
- [ ] Implement CraftingSystem (recipe table, material requirements)
- [ ] Implement StructureSystem (pattern detection, multi-tile assembly)
- [ ] Build interactive structures (workbench, forge, rune table)
- [ ] Test: craft tools, build base, create runes

### Phase 5: Depth & World Reaction (Layers + Events)
- [ ] Implement LayerSystem (surface ↔ cave transitions, depth rendering)
- [ ] Implement EventSystem (ecosystem balance tracking, boss trigger)
- [ ] Test: dig to cave, destabilize essence, trigger reaction

### Phase 6: Polish & Balance
- [ ] Playtest full 8-stage progression
- [ ] Balance essence extraction rates, crafting costs, boss difficulty
- [ ] Optimize for PICO-8 performance (chunking, spatial queries)

---

## PICO-8 Constraints & Considerations

**Memory**: ~8MB cart. Avoid massive entity tables, use efficient data structures.

**CPU**: Limited per-frame budget. Need:
- Chunking for world updates (only process loaded chunks)
- Spatial queries to avoid iterating all entities
- Lazy essence decay (not every tile every frame)

**Rendering**: 128×128 screen, 16-color palette.
- Depth visualization: use dithering, darker tile overlays, or transparency tricks
- Layer transitions: fade surface tiles out, cave tiles in

**Storage**: No external libraries — build everything from scratch.

---

## User Context

**Development Style**:
- Familiar with other terminal AI tools; wants to be deliberate with token usage
- Prefers clear task tracking (todo lists) and organized context
- Values smooth workflow over rushed exploration

**PICO-8 Experience**:
- Understands sandbox/exploration game design
- Knows Lua basics
- Expects help with PICO-8 quirks and constraints

---

## Quick Reference: File Structure (To Be Created)

```
pico-8-start/
├── main.lua           # Entry point, game loop
├── ecs.lua            # ECS framework (Entity, Component, System, Query)
├── config.lua         # Constants, essence types, layer defs, recipe table
├── world.lua          # Tile storage, chunk structure, essence maps
├── systems/
│   ├── render.lua
│   ├── input.lua
│   ├── mining.lua
│   ├── essence.lua
│   ├── inventory.lua
│   ├── crafting.lua
│   ├── structure.lua
│   ├── layer.lua
│   ├── chunk.lua
│   └── event.lua
├── components.lua     # Component definitions
├── entities.lua       # Entity factory functions
└── CLAUDE.md          # This file
```

---

## Next Steps

1. ✅ Context file created (you are here)
2. ⏭️ Create Phase 1 foundation files (main.lua, ecs.lua, config.lua, world.lua)
3. ⏭️ Build RenderSystem and basic world rendering
4. ⏭️ Test player spawn and terrain visibility
