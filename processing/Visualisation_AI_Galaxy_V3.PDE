Observation studyStar;
Observation imageStar;
Observation definitionStar;

float studyX = 200;
float studyY = 300;

float imageX = 500;
float imageY = 250;

float definitionX = 750;
float definitionY = 400;

void setup()
{
  size(1000,700);

  studyStar = new Observation();
  imageStar = new Observation();
  definitionStar = new Observation();

  studyStar.x = 200;
  studyStar.y = 300;
  studyStar.size = 30;
  studyStar.c = color(0,100,255);

  imageStar.x = 500;
  imageStar.y = 250;
  imageStar.size = 40;
  imageStar.c = color(255,100,200);

  definitionStar.x = 750;
  definitionStar.y = 400;
  definitionStar.size = 20;
  definitionStar.c = color(255,255,0);
}

void draw()
{
  background(0);

  drawTitle();

  drawLegend();

 studyStar.display();
 imageStar.display();
 definitionStar.display();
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

class Observation
{
  float x;
  float y;
  float size;

  color c;

  void display()
  {
    fill(c);
    noStroke();

    circle(x,y,size);
  }
}
