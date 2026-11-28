float studyX = 200;
float studyY = 300;

float imageX = 500;
float imageY = 250;

float definitionX = 750;
float definitionY = 400;

void setup()
{
  size(1000,700);
}

void draw()
{
  background(0);

  drawTitle();

  drawLegend();

  drawStar(studyX, studyY, 30, color(0,100,255));
  drawStar(imageX, imageY, 40, color(255,100,200));
  drawStar(definitionX, definitionY, 20, color(255,255,0));
}

void drawTitle()
{
  fill(255);
  textSize(20);
  text("AI Galaxy Prototype",20,30);
}

void drawLegend()
{
  fill(255);
  textSize(14);

  text("Blue = Study",20,80);
  text("Pink = Image Generation",20,100);
  text("Yellow = Definition",20,120);
}

void drawStar(float x, float y, float size, color c)
{
  fill(c);
  noStroke();
  circle(x,y,size);
}
