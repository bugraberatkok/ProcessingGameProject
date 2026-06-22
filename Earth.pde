class Earth {
  PImage tex;
  PShape globe;

  Earth() {
    tex = loadImage(ASSET_EARTH);
    globe = createShape(SPHERE, 180);
    globe.setTexture(tex);
    globe.setStroke(false);
  }


  void display() {
    pushMatrix();
    pushStyle();
    
    noStroke();
    translate(0, 50, -3000); // positioned at the end of the corridor
    rotateY(frameCount * 0.001);
    shape(globe);
    
    popStyle();
    popMatrix();
  }
}
