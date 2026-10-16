# Spatial route navigation

W/A/S/D selects nodes in the requested direction without wrapping. Horizontal selection scores forward distance plus half vertical distance; vertical selection scores vertical distance plus horizontal distance within a 64-pixel corridor. This permits both D and S to reach a nearby lower-right branch. Missing upward neighbors select the header Back button; S from Back restores the previous node, while the other directions stop there.

The builder derives four neighbor indices per node from the flow coordinates. Graph edits regenerate the navigation table automatically without adding a per-frame search. F confirms a node or Back; moving cancels a pending F action.

Diamond nodes have a filled dark-blue shadow offset two pixels right/down. The diagonal status lamp moves two pixels right and one up, leaving a pixel between it and the diamond border.

The photo wall uses the same non-wrapping directional controls. Single F links implemented photo slots to their graph achievement nodes in both directions; undeveloped placeholders do nothing. Double F on either page unlocks every graph node and all implemented achievement records, or clears both gameplay progress and achievements on the next double press. Moving cancels pending single-F navigation.

Every menu page has the same footer: four separate W, A, S, D keycaps followed by Move on the left and F Confirm on the right. Settings retains W/S row selection and A/D value editing. Home and return confirmation accept both key pairs. The six home-menu options wrap from the first to the last and back; graph/photo navigation and confirmation buttons stop at their edges.

Validation: python src/tools/build_game.py --skip-runtime-check passed (8118/8192 tokens, 65490/65535 characters). ROM resources and packed program references passed the build audits. No gameplay tests were run.

Packaging removes redundant spark-name metadata and directly selects the same four sprite frames (119-122). Sprite/map image data remains unchanged. Long string literals use the shortest safe Lua bracket delimiter.
