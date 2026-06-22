class Debris extends GameObject {
  float rotX, rotY, rotZ;
  float rotSpeedX, rotSpeedY;

  Debris(PShape model, float x, float y, float z) {
    this.model = model;
    this.x = x;
    this.y = y;
    this.z = z;
    this.speed = random(3, 6);
    this.rotX = random(TWO_PI);
    this.rotY = random(TWO_PI);
    this.rotZ = random(TWO_PI);
    this.rotSpeedX = random(-0.05, 0.05);
    this.rotSpeedY = random(-0.05, 0.05);
  }

  // Override update to include rotation, then call super for movement
  void update(float diffMult) {
    super.update(diffMult);
    rotX += rotSpeedX;
    rotY += rotSpeedY;
  }

  void reset() {
    z = random(SPAWN_Z_FAR, SPAWN_Z_NEAR);
    x = random(MIN_X, MAX_X);
    y = random(MIN_Y, MAX_Y);
  }

  void display() {
    pushMatrix();
    translate(x, y, z);
    rotateX(rotX);
    rotateY(rotY);
    rotateZ(rotZ);
    shape(model);
    popMatrix();
  }
}

// Helper to fulfill the Textured Cone requirement
PShape createCone(float radius, float heightVal, int sides, PImage tex) {
  PShape shp = createShape();
  shp.beginShape(QUAD_STRIP);
  shp.texture(tex);
  shp.noStroke();
  for (int i = 0; i <= sides; i++) {
    float angle = TWO_PI / sides * i;
    float vertexX = sin(angle) * radius;
    float vertexZ = cos(angle) * radius;
    float u = map(i, 0, sides, 0, tex.width);
    // Base of the cone
    shp.vertex(vertexX, -heightVal/2, vertexZ, u, 0);
    // Tip of the cone
    shp.vertex(0, heightVal/2, 0, u, tex.height);
  }
  shp.endShape();
  return shp;
}
