# F confirmation and Back navigation

P only opens the custom menu from gameplay. Menu pages ignore P and display no P hint. The generated update suppresses native PICO-8 pause interception.

Home and SELECT LEVEL use W/S to select the top-right Back button and return to content. F activates Back immediately and cancels any pending graph confirmation. ACHIEVEMENTS moves to Back from the top/bottom photo rows with W/S; W/S returns focus to the photos. Settings keeps its selectable header Back. The credits page keeps F Confirm, which returns to settings. The development dialog closes with F.

Build: python src/tools/build_game.py --skip-runtime-check
Capacity: 8122/8192 tokens, 65168/65535 characters. Resource and reference audits passed. No gameplay tests were run.
