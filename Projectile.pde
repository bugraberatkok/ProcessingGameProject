class Projectile {
  float x, y, z;
  float speed = 40;
  boolean active = true;

  Projectile(float x, float y, float z) {
    this.x = x;
    this.y = y;
    this.z = z;
  }

  void update() {
    z -= speed; // move forward away from camera
    if (z < -3000) {
      active = false; // destroy when too far
    }
  }

  void display() {
    pushMatrix();
    translate(x, y, z);
    
    noStroke();
    fill(0, 255, 0); // Green laser
    emissive(0, 255, 0); // Make it glow
    box(5, 5, 80); // Long thin box for laser shape
    emissive(0); // Reset emissive light
    
    popMatrix();
  }
}
