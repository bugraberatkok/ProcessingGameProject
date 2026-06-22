class Enemy extends GameObject {
  
  Enemy(PShape model, float x, float y, float z) {
    this.model = model;
    this.x = x;
    this.y = y;
    this.z = z;
    this.speed = random(5, 10);
  }

  void reset() {
    z = SPAWN_Z_FAR;
    x = random(MIN_X, MAX_X);
    y = random(MIN_Y, MAX_Y);
  }

  void display() {
    pushMatrix();
    translate(x, y, z);
    rotateX(PI);
    rotateY(-HALF_PI); // face toward the player
    shape(model);
    popMatrix();
  }
}
