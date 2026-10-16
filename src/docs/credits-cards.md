# LEARN MORE cards

Open Settings > Learn More. F advances through three cards; F on the last card loops to the welcome card. Each reveal takes roughly 1.1 seconds.

1. 2026 RHYNIC / GAMEJAM; white welcome to play.
2. THANKS ALL / TESTERS; the former email row scrolls A Program Duck, Rhynic Studio, 3, 4, 5, with a three-second slot for each entry. The final three names are placeholders.
3. Original ALL DESIGNED / BY ANTS and email.

The / ANTS header ends at x=123, aligned with the blue card. ending_reveal(t,true) is the reusable 8x8 left-to-right square reveal; calls without the second argument keep the existing ending reveal.

Build using python src/tools/build_game.py --skip-runtime-check. No runtime tests were requested or run.

Build completed with --skip-runtime-check: 8095/8192 tokens, 65383/65535 characters. Packed call audit resolved all 273 targets; original resource reconstruction checks passed. Published src/carts/practice.p8 and preview carts.
