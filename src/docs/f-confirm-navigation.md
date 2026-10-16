# F confirmation and Back navigation

P only opens the custom menu from gameplay. Menu pages ignore P and display no P hint. The generated update suppresses native PICO-8 pause interception.

Home has no header Back button. Its sixth bay is BACK; F opens RESUME GAME? with RETURN/CANCEL, A/D selects and F confirms. SELECT LEVEL uses W/S to select the top-right Back button and return to content. F activates Back immediately and cancels any pending graph confirmation. ACHIEVEMENTS moves to Back from the top/bottom photo rows with W/S; W/S returns focus to the photos. Settings keeps its selectable header Back. SELECT LEVEL shows four W/A/S/D keycaps with Move and a right-aligned F Confirm. The credits page keeps F Confirm, which returns to settings. The development dialog closes with F.

Build: python src/tools/build_game.py --skip-runtime-check
The build checks cartridge capacity and resource/reference integrity. No gameplay tests were run.
