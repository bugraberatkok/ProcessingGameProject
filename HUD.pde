class HUD {
  Game game;

  HUD(Game game) {
    this.game = game;
  }

  void display() {
    hint(DISABLE_DEPTH_TEST);
    camera(); // Reset camera for 2D UI
    
    textAlign(CENTER, CENTER);
    fill(255);
    textSize(32);
    
    if (game.state == game.STATE_START) {
      text("DOOMSDAY", width/2, height/2 - 40);
      textSize(20);
      text("Press ENTER to Start\nWASD to Move, SPACE to Fire\nPress C for Inspect Mode", width/2, height/2 + 20);
    } 
    else if (game.state == game.STATE_GAMEOVER) {
      fill(255, 0, 0);
      text("GAME OVER", width/2, height/2 - 40);
      fill(255);
      textSize(20);
      text("Final Score: " + game.score, width/2, height/2 + 10);
      text("Press ENTER to Restart", width/2, height/2 + 50);
    } 
    else if (game.state == game.STATE_PLAYING) {
      textAlign(LEFT, TOP);
      textSize(24);
      fill(255);
      text("Score: " + game.score, 20, 20);
      
      int timeSecs = (millis() - game.startTime) / 1000;
      text("Time: " + timeSecs + "s", 20, 50);
      text("Diff: x" + nf(game.diffMult, 1, 1), 20, 80);
      
      // Health
      text("Health: ", 20, 110);
      fill(0, 255, 0);
      for (int i = 0; i < game.health; i++) {
        rect(120 + (i * 20), 115, 15, 15);
      }
      
      // Ammo
      fill(255);
      text("Ammo: ", 20, 140);
      if (game.ammo > 0) {
        fill(0, 255, 255);
        for (int i = 0; i < game.ammo; i++) {
          rect(120 + (i * 15), 145, 10, 15);
        }
      } else {
        fill(255, 0, 0);
        float reloadProg = (float)game.reloadTimer / game.RELOAD_DUR;
        rect(120, 145, 60 * reloadProg, 15);
        text("RELOADING", 190, 140);
      }
    }
    
    hint(ENABLE_DEPTH_TEST);
  }
}
