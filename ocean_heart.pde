// 海洋：地球的蓝色心脏
// Ocean: The Blue Heart of Earth
// 使用Processing创建的人机交互动画

float time = 0;
float scale_factor = 1.0;
int bgColor = color(10, 50, 100);  // 深蓝色背景
ArrayList<Water> waters;
ArrayList<Fish> fishes;

void setup() {
  size(1200, 800);
  smooth();
  initializeOcean();
}

void draw() {
  background(bgColor);
  
  // 绘制波浪
  displayWaves();
  
  // 绘制海洋生物
  updateAndDisplayFishes();
  
  // 绘制心形（地球的蓝色心脏）
  drawOceanHeart();
  
  // 显示文字说明
  displayText();
  
  time += 0.02;
}

// 初始化海洋元素
void initializeOcean() {
  waters = new ArrayList<Water>();
  fishes = new ArrayList<Fish>();
  
  // 创建波浪
  for (int i = 0; i < width; i += 50) {
    waters.add(new Water(i, height * 0.6));
  }
  
  // 创建鱼类
  for (int i = 0; i < 8; i++) {
    fishes.add(new Fish(random(width), random(height * 0.3, height * 0.8)));
  }
}

// 显示波浪
void displayWaves() {
  fill(20, 100, 180, 150);
  stroke(100, 150, 220);
  strokeWeight(2);
  
  beginShape();
  for (int i = 0; i < width + 100; i += 10) {
    float y = height * 0.6 + sin((i * 0.01) + time) * 20;
    vertex(i, y);
  }
  vertex(width + 100, height);
  vertex(0, height);
  endShape(CLOSE);
}

// 更新并显示鱼类
void updateAndDisplayFishes() {
  for (Fish f : fishes) {
    f.update();
    f.display();
  }
}

// 绘制海洋心形（地球的蓝色心脏）
void drawOceanHeart() {
  pushMatrix();
  translate(width / 2, height / 2 - 50);
  scale(scale_factor);
  
  fill(0, 180, 255);  // 亮蓝色
  stroke(100, 200, 255);
  strokeWeight(3);
  
  // 绘制心形
  beginShape();
  for (float t = 0; t < TWO_PI; t += 0.01) {
    float x = 16 * pow(sin(t), 3);
    float y = 13 * cos(t) - 5 * cos(2*t) - 2 * cos(3*t) - cos(4*t);
    vertex(x * 8, -y * 8);
  }
  endShape(CLOSE);
  
  popMatrix();
}

// 显示文字说明
void displayText() {
  fill(150, 220, 255);
  textAlign(LEFT);
  textSize(14);
  text("海洋：地球的蓝色心脏 - Ocean: The Blue Heart of Earth", 20, 30);
  text("鼠标移动改变心形大小 - Move mouse to scale heart", 20, 50);
  text("71%的海洋是生命起源的摇篮", 20, height - 20);
}

// 鼠标交互
void mouseMoved() {
  // 根据鼠标位置改变心形大小
  scale_factor = map(mouseX, 0, width, 0.8, 1.5);
}

// 鼠标点击添加涟漪效果
void mousePressed() {
  // 添加新的涟漪
  for (int i = 0; i < 5; i++) {
    fishes.add(new Fish(mouseX + random(-50, 50), mouseY + random(-50, 50)));
  }
}

// 水波类
class Water {
  float x, y;
  float amplitude = 20;
  float frequency = 0.05;
  
  Water(float x, float y) {
    this.x = x;
    this.y = y;
  }
  
  void display() {
    fill(30, 120, 200);
    float offset = sin((x * frequency) + time) * amplitude;
    ellipse(x, y + offset, 30, 30);
  }
}

// 鱼类
class Fish {
  float x, y;
  float speedX, speedY;
  float size = random(15, 35);
  color fishColor;
  
  Fish(float x, float y) {
    this.x = x;
    this.y = y;
    this.speedX = random(-2, 2);
    this.speedY = random(-1, 1);
    this.fishColor = color(random(100, 255), random(150, 255), random(100, 200));
  }
  
  void update() {
    x += speedX;
    y += speedY;
    
    // 边界反弹
    if (x < 0 || x > width) speedX *= -1;
    if (y < 0 || y > height) speedY *= -1;
    
    x = constrain(x, 0, width);
    y = constrain(y, 0, height);
  }
  
  void display() {
    fill(fishColor);
    stroke(100);
    
    // 绘制鱼身
    ellipse(x, y, size, size * 0.6);
    
    // 绘制鱼尾
    triangle(x + size/2, y, x + size, y - size/4, x + size, y + size/4);
    
    // 绘制鱼眼
    fill(255);
    ellipse(x - size/4, y - size/4, size/6, size/6);
  }
}
