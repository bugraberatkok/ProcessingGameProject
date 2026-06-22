class EnergyOrb extends GameObject {
  
  EnergyOrb(float x, float y, float z) {
    this.x = x;
    this.y = y;
    this.z = z;
    this.speed = random(4, 8);
  }

  void reset() {
    z = random(-6000, -800); // Much wider range for random respawn time
    x = random(MIN_X, MAX_X);
    y = random(MIN_Y, MAX_Y);
  }

  void display() {
    pushMatrix();
    translate(x, y, z);
    rotateY(frameCount * 0.08);

    noStroke();
    fill(0, 180, 255);
    emissive(0, 80, 180);
    sphere(25);
    emissive(0);

    popMatrix();
  }
}
