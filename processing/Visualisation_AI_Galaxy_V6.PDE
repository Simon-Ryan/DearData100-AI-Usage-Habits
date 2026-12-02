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


// Store all observations inside an ArrayList

ArrayList<Observation> observations;


void setup()
{
  size(1000,700);

  observations = new ArrayList<Observation>();


  // =====================================
  // Sample observations
  // =====================================

  observations.add(
    new Observation(
      "Copilot",
      "Study",
      18,
      5,
      200,
      300
    )
  );

  observations.add(
    new Observation(
      "ChatGPT",
      "Image Generation",
      14,
      4,
      500,
      250
    )
  );

  observations.add(
    new Observation(
      "Gemini",
      "Definition",
      5,
      5,
      750,
      400
    )
  );

  observations.add(
    new Observation(
      "Copilot",
      "Coding",
      22,
      5,
      350,
      500
    )
  );

  observations.add(
    new Observation(
      "ChatGPT",
      "Research",
      12,
      4,
      650,
      180
    )
  );

  observations.add(
    new Observation(
      "Copilot",
      "Productivity",
      8,
      4,
      850,
      300
    )
  );

  observations.add(
    new Observation(
      "ChatGPT",
      "Writing",
      10,
      4,
      120,
      500
    )
  );

  observations.add(
    new Observation(
      "Gemini",
      "Shopping",
      9,
      3,
      900,
      200
    )
  );
}


void draw()
{
  background(0);

  drawTitle();

  drawLegend();


  // Loop through every Observation
  // and display it

  for(Observation obs : observations)
  {
    obs.display();
  }
}


// =======================================
// Title
// =======================================

void drawTitle()
{
  fill(255);

  textSize(22);

  text("AI Usage Galaxy",20,30);
}


// =======================================
// Legend
// =======================================

void drawLegend()
{
  fill(255);

  textSize(14);

  text("Blue = Study",20,80);

  text("Green = Coding",20,100);

  text("Yellow = Definition",20,120);

  text("Purple = Research",20,140);

  text("Pink = Image Generation",20,160);

  text("Orange = Shopping",20,180);

  text("Cyan = Productivity",20,200);

  text("White = Writing",20,220);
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


  // Constructor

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


  // Display Observation

  void display()
  {
    float starSize = duration * 1.5;


    // Determine colour
    // using category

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

    else
    {
      fill(255);
    }

    noStroke();

    circle(x,y,starSize);


    // Check if mouse
    // is hovering over star

    if(dist(mouseX,mouseY,x,y) < starSize/2)
    {
      displayInfo();
    }
  }


  // Display extra information

  void displayInfo()
  {
    fill(255);

    textSize(12);

    text("Tool: " + tool,
      x + 20,
      y);

    text("Category: " + category,
      x + 20,
      y + 15);

    text("Duration: " + duration + " mins",
      x + 20,
      y + 30);

    text("Usefulness: " + usefulness,
      x + 20,
      y + 45);
  }
}
