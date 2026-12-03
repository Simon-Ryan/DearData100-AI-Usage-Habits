import java.util.ArrayList;

// =======================================
// AI Galaxy Visualisation V7
//
// Uses:
// - Class
// - Constructor
// - Objects
// - ArrayList
// - Hover interaction
//
// Each Observation represents
// one AI interaction.
// =======================================

ArrayList<Observation> observations;

void setup()
{
  size(1200,800);

  observations = new ArrayList<Observation>();

  // Original observations

  observations.add(new Observation("Copilot","Study",18,5,200,300));
  observations.add(new Observation("ChatGPT","Image Generation",14,4,500,250));
  observations.add(new Observation("Gemini","Definition",5,5,750,400));
  observations.add(new Observation("Copilot","Coding",22,5,350,500));
  observations.add(new Observation("ChatGPT","Research",12,4,650,180));
  observations.add(new Observation("Copilot","Productivity",8,4,850,300));
  observations.add(new Observation("ChatGPT","Writing",10,4,120,500));
  observations.add(new Observation("Gemini","Shopping",9,3,900,200));

  // Additional observations

  observations.add(new Observation("Copilot","Definition",3,5,180,150));
  observations.add(new Observation("ChatGPT","Study",22,5,280,220));
  observations.add(new Observation("Copilot","Research",12,4,400,170));
  observations.add(new Observation("ChatGPT","Image Generation",10,4,550,130));
  observations.add(new Observation("Gemini","Definition",5,5,700,240));
  observations.add(new Observation("Copilot","Productivity",8,4,820,180));
  observations.add(new Observation("ChatGPT","Writing",13,5,920,260));
  observations.add(new Observation("Gemini","Shopping",10,3,150,400));
  observations.add(new Observation("Copilot","Coding",25,5,300,500));
  observations.add(new Observation("ChatGPT","Research",11,4,430,420));
  observations.add(new Observation("ChatGPT","Image Generation",12,5,580,520));
  observations.add(new Observation("Copilot","Study",17,5,730,460));
  observations.add(new Observation("Gemini","Definition",4,5,860,390));
  observations.add(new Observation("ChatGPT","Writing",8,4,940,520));
  observations.add(new Observation("Copilot","Productivity",9,4,110,620));
  observations.add(new Observation("ChatGPT","Image Generation",16,5,260,650));
  observations.add(new Observation("Copilot","Coding",20,5,470,630));
  observations.add(new Observation("Gemini","Definition",5,5,640,610));
  observations.add(new Observation("ChatGPT","Research",10,4,820,650));
  observations.add(new Observation("Copilot","Study",18,5,930,600));
}

void draw()
{
  background(0);

  drawBackgroundStars();

  drawTitle();

  drawLegend();

  for (Observation obs : observations)
  {
    obs.display();
  }
}


// =======================================
// Background Stars
// =======================================

void drawBackgroundStars()
{
  fill(255,255,255,40);

  for(int i = 0; i < 150; i++)
  {
    circle(
      random(width),
      random(height),
      2
    );
  }
}


// =======================================
// Title
// =======================================

void drawTitle()
{
  fill(255);

  textSize(24);

  text(
    "AI Usage Galaxy",
    20,
    35
  );

  textSize(14);

  text(
    "Observations Loaded: "
    + observations.size(),
    20,
    60
  );
}


// =======================================
// Legend
// =======================================

void drawLegend()
{
  fill(255);

  textSize(14);

  text("Blue = Study",20,100);
  text("Green = Coding",20,120);
  text("Yellow = Definition",20,140);
  text("Purple = Research",20,160);
  text("Pink = Image Generation",20,180);
  text("Orange = Shopping",20,200);
  text("Cyan = Productivity",20,220);
  text("White = Writing",20,240);
}


// =======================================
// Observation Class
// =======================================

class Observation
{
  String tool;
  String category;

  int duration;
  int usefulness;

  float x;
  float y;

  Observation(
    String tool,
    String category,
    int duration,
    int usefulness,
    float x,
    float y
  )
  {
    this.tool = tool;
    this.category = category;

    this.duration = duration;
    this.usefulness = usefulness;

    this.x = x;
    this.y = y;
  }


  void display()
  {
    float starSize =
      duration * 1.5;

    setColour();

    noStroke();

    circle(
      x,
      y,
      starSize
    );

    if(
      dist(
        mouseX,
        mouseY,
        x,
        y
      ) < starSize / 2
    )
    {
      displayInfo();
    }
  }


  void setColour()
  {
    if(category.equals("Study"))
    {
      fill(0,100,255);
    }

    else if(category.equals("Coding"))
    {
      fill(0,255,100);
    }

    else if(category.equals("Definition"))
    {
      fill(255,255,0);
    }

    else if(category.equals("Research"))
    {
      fill(180,0,255);
    }

    else if(category.equals("Image Generation"))
    {
      fill(255,100,200);
    }

    else if(category.equals("Shopping"))
    {
      fill(255,150,0);
    }

    else if(category.equals("Productivity"))
    {
      fill(0,255,255);
    }

    else if(category.equals("Writing"))
    {
      fill(255);
    }

    else
    {
      fill(170);
    }
  }


  void displayInfo()
  {
    fill(255);

    textSize(12);

    text(
      "Tool: " + tool,
      x + 20,
      y
    );

    text(
      "Category: " + category,
      x + 20,
      y + 15
    );

    text(
      "Duration: "
      + duration
      + " mins",
      x + 20,
      y + 30
    );

    text(
      "Usefulness: "
      + usefulness,
      x + 20,
      y + 45
    );
  }
}
