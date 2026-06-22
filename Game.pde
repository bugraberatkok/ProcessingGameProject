class Game {
  PShape enemyModel;
  PShape playerModel;
  PShape debrisModel;
  
  Earth earth;
  StarField starField;
  Ground ground;
  
  Player player;
  ArrayList<Enemy> enemies;
  ArrayList<Projectile> projectiles;
  ArrayList<Debris> debrisList;
  EnergyOrb energyOrb;
  
  HUD hud;
  
  // States
  final int STATE_START = 0;
  final int STATE_PLAYING = 1;
  final int STATE_GAMEOVER = 2;
  int state = STATE_START;
  
  // Rules
  int health = 3;
  int maxHealth = 3;
  int score = 0;
  int ammo = 5;
  int maxAmmo = 5;
  int reloadTimer = 0;
  final int RELOAD_DUR = 120; // 2 seconds at 60fps
  
  int startTime = 0;
  float diffMult = 1.0;
  
  Game() {
    earth = new Earth();
    starField = new StarField(250);
    ground = new Ground();
    hud = new HUD(this);
    
    playerModel = loadShape(ASSET_PLAYER);
    enemyModel = loadShape(ASSET_ENEMY);
    playerModel.scale(100);
    enemyModel.scale(45);
    
    player = new Player(playerModel);
    
    enemies = new ArrayList<Enemy>();
    for (int i = 0; i < 3; i++) {
      enemies.add(new Enemy(enemyModel, random(MIN_X, MAX_X), random(MIN_Y, MAX_Y), random(SPAWN_Z_FAR, SPAWN_Z_NEAR)));
    }
    
    energyOrb = new EnergyOrb(random(MIN_X, MAX_X), random(MIN_Y, MAX_Y), SPAWN_Z_NEAR);
    projectiles = new ArrayList<Projectile>();
    
    debrisModel = createCone(20, 80, 12, ground.texture);
    debrisList = new ArrayList<Debris>();
    for(int i = 0; i < 4; i++) {
      debrisList.add(new Debris(debrisModel, random(MIN_X, MAX_X), random(MIN_Y, MAX_Y), random(SPAWN_Z_FAR, SPAWN_Z_NEAR)));
    }
  }
  
  void startGame() {
    health = maxHealth;
    score = 0;
    ammo = maxAmmo;
    reloadTimer = 0;
    diffMult = 1.0;
    startTime = millis();
    
    player.reset();
    projectiles.clear();
    while (enemies.size() > 3) {
      enemies.remove(enemies.size() - 1);
    }
    for (Enemy e : enemies) { e.reset(); }
    for (Debris d : debrisList) { d.reset(); }
    energyOrb.reset();
    
    state = STATE_PLAYING;
  }
  
  void update() {
    if (state != STATE_PLAYING) return;
    
    // Difficulty scaling: increases over time
    diffMult = 1.0 + ((millis() - startTime) / 10000.0) * 0.2; 
    
    // Ammo reload
    if (ammo == 0) {
      reloadTimer++;
      if (reloadTimer >= RELOAD_DUR) {
        ammo = maxAmmo;
        reloadTimer = 0;
      }
    }
    
    // Dynamic Enemy Spawning
    int targetEnemies = 2 + (int)diffMult; 
    while (enemies.size() < targetEnemies) {
      enemies.add(new Enemy(enemyModel, random(MIN_X, MAX_X), random(MIN_Y, MAX_Y), random(SPAWN_Z_FAR, SPAWN_Z_NEAR)));
    }
    
    starField.update();
    player.update();
    
    for (Enemy e : enemies) { e.update(diffMult); }
    for (Debris d : debrisList) { d.update(diffMult); }
    for (int i = projectiles.size() - 1; i >= 0; i--) {
      Projectile p = projectiles.get(i);
      p.update();
      if (!p.active) projectiles.remove(i);
    }
    
    energyOrb.update(diffMult);
    
    checkPlayerCollisions();
    checkProjectileCollisions();
    
    if (health <= 0) {
      state = STATE_GAMEOVER;
    }
  }
  
  void display() {
    if (state == STATE_PLAYING || state == STATE_GAMEOVER) {
      starField.display();
      earth.display();
      ground.display();
      
      drawShadows();
      
      player.display();
      for (Enemy e : enemies) { e.display(); }
      for (Debris d : debrisList) { d.display(); }
      for (Projectile p : projectiles) { p.display(); }
      energyOrb.display();
    }
    
    hud.display();
  }
  
  void drawShadows() {
    pushStyle();
    noStroke();
    fill(0, 150);
    
    pushMatrix(); translate(player.x, GROUND_Y, player.z); rotateX(HALF_PI); ellipse(0, 0, 80, 40); popMatrix();
    
    for (Enemy e : enemies) {
      pushMatrix(); translate(e.x, GROUND_Y, e.z); rotateX(HALF_PI); ellipse(0, 0, 60, 30); popMatrix();
    }
    for (Debris d : debrisList) {
      pushMatrix(); translate(d.x, GROUND_Y, d.z); rotateX(HALF_PI); ellipse(0, 0, 50, 25); popMatrix();
    }
    pushMatrix(); translate(energyOrb.x, GROUND_Y, energyOrb.z); rotateX(HALF_PI); ellipse(0, 0, 50, 25); popMatrix();
    
    popStyle();
  }
  
  void handleKeyPressed(char k, int keyCodeVal) {
    if (state == STATE_START || state == STATE_GAMEOVER) {
      if (keyCodeVal == ENTER || keyCodeVal == RETURN) {
        startGame();
      }
    } else if (state == STATE_PLAYING) {
      if (k == ' ') fireProjectile();
      else player.setInput(k, true);
    }
  }
  
  void handleKeyReleased(char k) {
    player.setInput(k, false);
  }
  
  void fireProjectile() {
    if (ammo > 0) {
      projectiles.add(new Projectile(player.x, player.y, player.z));
      ammo--;
    }
  }
  
  void checkPlayerCollisions() {
    float playerRadius = 40; 
    float enemyRadius = 30;
    float orbRadius = 25; 
    float debrisRadius = 20;
    
    for (Enemy e : enemies) {
      if (dist(player.x, player.y, player.z, e.x, e.y, e.z) < playerRadius + enemyRadius) {
        health--; 
        e.reset();
      }
    }
    for (Debris d : debrisList) {
      if (dist(player.x, player.y, player.z, d.x, d.y, d.z) < playerRadius + debrisRadius) {
        health--; 
        d.reset();
      }
    }
    if (dist(player.x, player.y, player.z, energyOrb.x, energyOrb.y, energyOrb.z) < playerRadius + orbRadius) {
      score += 50;
      if (health < maxHealth) health++; 
      energyOrb.reset();
    }
  }
  
  void checkProjectileCollisions() {
    float enemyRadius = 30;
    float projRadius = 10;
    
    for (int i = projectiles.size() - 1; i >= 0; i--) {
      Projectile p = projectiles.get(i);
      boolean hit = false;
      for (Enemy e : enemies) {
        if (dist(p.x, p.y, p.z, e.x, e.y, e.z) < projRadius + enemyRadius) {
          score += 10;
          e.reset();
          hit = true;
          break;
        }
      }
      if (hit) projectiles.remove(i);
    }
  }
}
