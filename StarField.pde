class Star {
  float x, y, z;
  
  Star() {
    reset();
    // Scatter them initially so they aren't all at the back
    z = random(STAR_MIN_Z, DESPAWN_Z); 
  }
  
  void reset() {
    if (random(1) < 0.5) {
      x = random(-1800, -300); // left corridor wall
    } else {
      x = random(300, 1800);   // right corridor wall
    }
    y = random(-800, 400);
    z = STAR_MIN_Z;
  }
  
  void update() {
    z += 8;
    if (z > DESPAWN_Z) {
      reset();
    }
  }
  
  void display() {
    point(x, y, z);
  }
}

class StarField {
  Star[] stars;

  StarField(int count) {
    stars = new Star[count];
    for (int i = 0; i < count; i++) {
      stars[i] = new Star();
    }
  }

  void update() {
    for (Star s : stars) {
      s.update();
    }
  }

  void display() {
    pushStyle();
    stroke(255);
    strokeWeight(4);
    for (Star s : stars) {
      s.display();
    }
    popStyle();
  }
}
