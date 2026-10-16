# Fifth-level deployment HUD

The deployed overview moves one native pixel right (its right-edge anchor is 127). The ammunition frame extends to y=89, leaving a black pixel below the final cell. Filled cells reuse the friendly projectile texture from the existing cache at (120,48), with yellow palette mapping; empty cells remain grey. Ammo is drawn during the portrait atlas swap, avoiding extra sprite-bank copies per cell.

Deployment controls: F fires once per press, S exits. Shot cost and cooldown remain 5 energy and 30 frames. Outside deployment, F still feeds the turret. F edge state is synchronized when menus and reward dialogs close; scene/intro handling already consumes the current press. The unused charge/lock counters have been removed in favor of the existing fifth-level input-edge table.

Build: python src/tools/build_game.py --skip-runtime-check passed (8112/8192 tokens, 65469/65535 characters). Resource and reference audits passed. No gameplay tests were run.

Integrated main commit 579cbd3, retaining the full 64x64 Boss sprite hit area for projectiles.
