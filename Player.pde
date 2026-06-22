class Player {
  PShape model;
  float x = 0;
  float y = 0;
  float z = 0;
  
  float targetX = 0;
  float targetY = 0;
  float speed = 15;
  
  boolean moveLeft, moveRight, moveUp, moveDown;

  Player(PShape model) {
    this.model = model;
  }

  void reset() {
    x = 0; y = 0; z = 0;
    targetX = 0; targetY = 0;
    moveLeft = false; moveRight = false; moveUp = false; moveDown = false;
  }

  void update() {
    if (moveLeft) targetX -= speed;
    if (moveRight) targetX += speed;
    if (moveUp) targetY -= speed;
    if (moveDown) targetY += speed;
    
    // Constrain to keep player in view (bounds)
    targetX = constrain(targetX, MIN_X, MAX_X);
    targetY = constrain(targetY, MIN_Y, MAX_Y);
    
    // Smooth lerp for movement
    x = lerp(x, targetX, 0.1);
    y = lerp(y, targetY, 0.1);
  }
  
  void setInput(char k, boolean state) {
    k = Character.toLowerCase(k);
    if (k == 'a') moveLeft = state;
    if (k == 'd') moveRight = state;
    if (k == 'w') moveUp = state;
    if (k == 's') moveDown = state;
  }

  void display() {
    pushMatrix();
    translate(x, y, z);
    rotateY(-HALF_PI);
    
    fill(180, 0, 220);
    noStroke();
    shape(model);
    popMatrix();
  }
}
