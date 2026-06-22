# Doomsday 🚀

**Doomsday** is a 3D space runner/shooter developed in **Java** using the **Processing** (`P3D`) engine. Developed as a final project for a Computer Animation and Graphics course, this game demonstrates advanced 3D rendering techniques, custom geometry generation, and clean Object-Oriented Programming (OOP) architecture.

## 🎮 Gameplay
You pilot an experimental alien interception craft navigating a high-speed orbital corridor towards Earth. Your objective is to survive as long as possible while avoiding heavily armed F-22 raptors and indestructible space debris.

*   **Dynamic Difficulty:** The game utilizes a time-based scaling multiplier. As you survive longer, enemies and debris move faster, and the F-22 swarm size dynamically increases to create a bullet-hell scenario.
*   **Resource Management:** You have a limited laser magazine (5 shots). Depleting your ammo forces a critical 2-second reload penalty where you are defenseless.
*   **Risk vs. Reward:** Collect glowing blue Energy Orbs to heal and boost your score, but doing so requires flying into the hazardous spawn lanes.

## ⚙️ Technical Highlights (Portfolio Notes)

This project was intentionally over-engineered to showcase robust software architecture and graphics programming concepts:

*   **Object Pooling (Memory Efficiency):** Instead of continuously instantiating and destroying objects (which causes garbage collection lag), the game recycles them. When an enemy or star passes the camera, its Z-coordinate is reset to the far-clipping plane with randomized X/Y coordinates.
*   **OOP Inheritance & Polymorphism:** Created an abstract `GameObject` superclass. `Enemy`, `Debris`, and `EnergyOrb` all extend this class to eliminate duplicated movement math, overriding only their specific `display()` and `reset()` behaviors.
*   **Facade Pattern:** The main `Doomsday.pde` sketch acts merely as a wrapper, passing all heavy lifting to `Game.pde` (the manager), while rendering is entirely decoupled to `HUD.pde`.
*   **Bounding Sphere Collisions:** Implemented lightweight 3D Euclidean distance calculations (`dist()`) for hit detection, utilizing intentionally "forgiving" hitboxes (hitbox shrinking) to improve player experience and fairness.
*   **Custom 3D Geometry:** Bypassed basic primitives by generating custom 3D Cones using trigonometric loops (`sin/cos`) and `QUAD_STRIP` mapping to wrap the metallic texture around the debris.
*   **Cinematic Camera & Lerp:** Uses Linear Interpolation (`lerp`) to give the spacecraft smooth, momentum-based movement. The dynamic follow-camera calculates parallax logic to trail behind the player slightly rather than snapping rigidly.
*   **Depth Perception Solution:** Solved a classic 3D space problem by projecting semi-transparent 2D drop-shadows directly onto the ground plane beneath all flying entities, perfectly anchoring them in Z-space.

## 🕹️ Controls
*   `W` `A` `S` `D` - Move spacecraft (Up, Left, Down, Right)
*   `SPACE` - Fire Red Laser
*   `ENTER` - Start / Restart Game
*   `C` - Toggle 'Inspect Mode' (Detaches camera. Click & Drag to orbit the 3D scene, Scroll to Zoom)

## 🛠️ Installation & Setup
1. Download and install [Processing 4](https://processing.org/download).
2. Clone or download this repository.
3. Open `Doomsday.pde` in the Processing IDE.
4. Ensure the `data/` folder (containing `.obj` files and `.jpg` textures) is in the same directory as the `.pde` files.
5. Press the **Run** button to compile and launch in Fullscreen P3D mode.

## 📂 Project Structure
```text
/Doomsday
  ├── Doomsday.pde       # Main setup, camera matrix, and input routing
  ├── Game.pde           # State machine, collision logic, and entity manager
  ├── Constants.pde      # Global limits, spawn bounds, and asset paths
  ├── GameObject.pde     # Abstract base class for moving entities
  ├── Player.pde         # Smooth-dampening 2D movement logic
  ├── Enemy.pde          # F-22 Object
  ├── EnergyOrb.pde      # Emissive healing object
  ├── Debris.pde         # Custom generated QUAD_STRIP geometry
  ├── Projectile.pde     # Laser logic
  ├── HUD.pde            # 2D Orthographic overlay rendering
  ├── StarField.pde      # Tunnel-effect background simulation
  ├── Earth.pde          # Rotating visual goal
  ├── Ground.pde         # Textured floor plane
  └── /data              # 3D models and image textures
```
