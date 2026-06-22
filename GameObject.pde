// Base class for all moving entities in the game.
// Prevents copy-pasting the same update logic!
abstract class GameObject {
  float x, y, z;
  float speed;
  PShape model; // Can be null if drawing manually (like EnergyOrb)
  
  void update(float diffMult) {
    z += speed * diffMult;
    if (z > DESPAWN_Z) {
      reset();
    }
  }
  
  abstract void reset();
  abstract void display();
}
