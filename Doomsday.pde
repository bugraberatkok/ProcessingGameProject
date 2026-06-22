Game game;

boolean inspectMode = false;
float rotX = 0;
float rotY = 0;
float zoom = 400;

void setup() {
  fullScreen(P3D);
  game = new Game();
}

void draw() {
  background(0);
  lights();
  
  // Camera handling
  if (inspectMode) {
    // INSPECT MODE: orbit around the center (Requirement 6)
    camera(
      0, 0, zoom,  // eye
      0, 0, 0,     // center
      0, 1, 0      // up
    );
    rotateX(rotX);
    rotateY(rotY);
  } else {
    // Play Mode: camera active if game is playing or game over
    // Trails slightly behind and follows the player movements dynamically
    float camX = game.player.x * 0.8;
    float camY = game.player.y * 0.8 - 200; // sit higher and follow closer on Y
    float camZ = game.player.z + 400; // sit behind
    
    camera(
      camX, camY, camZ,
      game.player.x, game.player.y, game.player.z - 1000, // Look ahead exactly at player's lane
      0, 1, 0
    );
  }

  game.update();
  game.display();
}

void keyPressed() {
  if (key == 'c' || key == 'C') {
    inspectMode = !inspectMode;
  } else {
    game.handleKeyPressed(key, keyCode);
  }
}

void keyReleased() {
  game.handleKeyReleased(key);
}

// Mouse controls for inspect mode (Requirement 6)
void mouseDragged() {
  if (inspectMode) {
    rotY += (mouseX - pmouseX) * 0.01;
    rotX -= (mouseY - pmouseY) * 0.01;
  }
}

void mouseWheel(MouseEvent event) {
  if (inspectMode) {
    float e = event.getCount();
    zoom += e * 20;
  }
}
