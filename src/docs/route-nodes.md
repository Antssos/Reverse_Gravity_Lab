# Numbered route graph

The graph keeps its original node styling, selected outlines, status markers, directional navigation and proportional scroll indicator. Green handwritten notes are not rendered.

Main route:

LEVEL 1 -> D1.1 -> M1.1 -> D1.2 -> M1.2 -> D1.3 -> LEVEL 2 -> M2.1 -> LEVEL 3 -> D3.1 -> M3.1 -> D3.2 -> M3.2 -> C3.1 -> LEVEL 4 -> D4.1 -> M4.1 -> D4.2 -> LEVEL 5 -> D5.1 -> M5.1 -> D5.2 -> M5.2 -> D5.3.

G1 branches below LEVEL 2; G2 below D3.1; G3 below D4.1; G4 below D5.1. The existing dotted gift line is preserved.

C3.1 branches to F1 (Luna). D5.3 branches to F2 (Terra) and F3 (Sol). All F nodes use the same 41x25 frame as LEVEL headers. Each ending connects vertically to its own achievement above it. There are no ordinary achievement placeholders.

D = dialogue/animation; M = movement; G = gift; C = choice. Labels show only these identifiers, not the handwritten green notes. Stage headers remain explicit even where their initial state duplicates the next node.

Node records are in game/main_menu.lua and mirrored in route-nodes.json. To attach a future achievement, add a child of the named node above its x position, action 11 and its achievement ID, keeping the three ending achievement records last for gallery navigation.

Granular entries distinguish the first-level introduction, first-full charge instruction and second collection segment; third-level pre/post-EVE support; fifth-level phase animation versus active phase-two movement.

Build: python src/tools/build_game.py --skip-runtime-check. No runtime tests requested.
