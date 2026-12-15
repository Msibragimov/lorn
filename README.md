![Lorn](docs/banner.png)

# Lorn

**A 2D precision pixel platformer in Godot 4.6 built around two-tier risk-reward level design — approachable to clear, unforgiving to 100%.**

### ▶ [Play Lorn in your browser → msibragimov.github.io/play/lorn](https://msibragimov.github.io/play/lorn/)

![Godot 4.6](https://img.shields.io/badge/Godot-4.6-478CBF?logo=godotengine&logoColor=white)
![GDScript](https://img.shields.io/badge/GDScript-2D-2C3E50)
![Focus](https://img.shields.io/badge/Focus-Level_Design-D9A441)
![Web Demo](https://img.shields.io/badge/Playable-HTML5_%2F_WebAssembly-3B7A57)
![License](https://img.shields.io/badge/Code-MIT-3B7A57)

![Lorn gameplay preview](docs/gameplay.gif)

---

## Level Design Philosophy (What Makes It Unique)

1. **Two-Tier Challenge Curve (Clear vs. 100%)**
   The main route is tuned for moderate, engaging difficulty so players can reach the end with steady focus. However, **collecting all 11 coins** pushes you into risky pockets, tight cliff drops, and narrow moving-platform timings where every jump counts.
2. **Deliberate Hazard Choreography**
   Green and red slime patrols (driven by 4-way `RayCast2D` ledge & wall sensors) and animated moving platforms (`platform`, `sand_platform`) are placed around likely micro-mistakes — punishing autopilot movement and rewarding crisp timing.
3. **Diegetic World Signposting & "One-More-Try" Flow**
   Instead of heavy UI overlays, minimalist pixel prompts placed directly into the terrain (`"Space to jump."`, `"Jump.."`, `"Some cute enemies..."`, `"Wait..."`, `"<--leap of faith"`, `"Almost there..."`) guide, tease, and dare the player into blind drops and secret paths — playtested with friends who kept restarting until clearing 100%.

---

## Controls

| Key | Action |
| :--- | :--- |
| `A` / `D` or `←` / `→` | Move left / right |
| `Space` / `W` / `↑` | Jump |

---

## Architecture

```mermaid
flowchart LR
  GM["GameManager (Score & UI)"] --- LVL["game.tscn (TileMap + Platforms + Labels)"]
  LVL --> PLY["Player (CharacterBody2D + Camera2D)"]
  LVL --> ENM["Slimes (4x RayCast2D patrol AI)"]
  LVL --> COL["Coins (11 risk-reward pickups) & Killzone"]
```

---

## Running Locally

1. Clone the repo and open `project.godot` in **Godot 4.6+**.
2. Press **`F5`** to run `scenes/game.tscn`.
3. To export the single-threaded WebAssembly build (compatible with static hosts without COOP/COEP headers), use the included **Web** preset in `export_presets.cfg`.

---

## Project Structure

```text
lorn/
├── scenes/        # game.tscn level, player, green/red slimes, platforms, coins, killzone, music
├── scripts/       # player.gd, slime.gd, coin.gd, killzone.gd, game_manager.gd
├── assets/        # CC0 sprites, WAV SFX, music & PixelOperator8 fonts
└── docs/          # Banner & gameplay preview GIF
```

---

## Credits & License

- **Level design, pacing & modifications**: Muhammadsaid Ibragimov ([Onigiri](https://msibragimov.github.io))
- **Core learning foundation**: Built while learning Godot 4; foundational player/slime controller mechanics follow Brackeys' Godot beginner tutorial, while all level architecture, hazard placement, 11-coin routing, and difficulty tuning are original.
- **Sprites, audio & fonts**: Brackeys' Platformer Bundle (CC0).
- **Project code & scenes**: [MIT License](LICENSE).
