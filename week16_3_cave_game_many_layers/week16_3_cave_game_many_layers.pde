// week16_3_cave_game_many_layers
// 模仿皮克敏地下洞窟的多層視差移動

void setup() {
  size(600, 400);
}

void draw() {
  background(#0646C4);

  drawBackground();
  drawCharacters();
  drawForeground();
}

// ---------------------------------
// 遠方背景：移動速度比較慢
// ---------------------------------
void drawBackground() {
  fill(#675AFF);

  float shift = frameCount % 350 / 5.0;

  for (int i = 0; i < 10; i++) {
    rect(i * 70 - shift, 150, 40, 150);
  }
}

// ---------------------------------
// 皮克敏角色
// ---------------------------------
void drawCharacters() {

  fill(#FF0818);
  ellipse(250, 250, 18, 38);

  fill(#FFDD2E);
  ellipse(220, 250, 18, 38);

  fill(#0017FF);
  ellipse(190, 250, 18, 38);

  fill(#D502E5);
  ellipse(160, 250, 23, 43);
}

// ---------------------------------
// 近處前景：移動速度比較快
// 長方形高低、寬度、顏色有所變化
// ---------------------------------
void drawForeground() {

  int[] heights = {
    100, 140, 80, 120, 160,
    90, 130, 70, 150, 110
  };

  color[] colors = {
    #231C74, #29227F, #342B8C,
    #201963, #30277E
  };

  float shift = (frameCount * 2) % 700;

  for (int i = 0; i < 21; i++) {

    int index = i % 10;

    float x = i * 70 - shift;
    float h = heights[index];

    fill(colors[index % 5]);

    // 高低不同的長方形
    rect(x, 400 - h, 75, h);
  }
}
