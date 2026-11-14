void setup()
{
  size(1000,700);
}

void draw()
{
  background(0);

  drawTitle();

  drawStar(200,300,30,color(0,100,255));
  drawStar(500,250,40,color(255,100,200));
  drawStar(750,400,20,color(255,255,0));
}

void drawTitle()
{
  fill(255);
  textSize(20);
  text("AI Galaxy Prototype",20,30);
}

void drawStar(float x, float y, float size, color c)
{
  fill(c);
  circle(x,y,size);
}
