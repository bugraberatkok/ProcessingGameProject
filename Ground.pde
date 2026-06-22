class Ground {
  PImage texture;

  float y = 120;
  float w = 800;
  float l = 2400;

  Ground() {
    texture = loadImage(ASSET_GROUND); // file goes in the data folder
  }

  void display() {
    pushMatrix();
    translate(0, y, 0);
    rotateX(HALF_PI);

    noStroke();
    
    tint(220, 220, 220);
    beginShape();
    texture(texture);

    vertex(-w/2, -l, 0, 0);
    vertex(w/2, -l, texture.width, 0);
    vertex(w/2, l, texture.width, texture.height);
    vertex(-w/2, l, 0, texture.height);

    endShape();

    popMatrix();
  }
}
