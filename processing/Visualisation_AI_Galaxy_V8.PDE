import java.util.ArrayList;

// =======================================
// AI Galaxy Visualisation
//
// Dear Data 100 Project
//
// This visualisation represents AI
// interactions as stars in a galaxy.
//
// Colour  = Activity Type
// Size    = Duration
// Hover   = Detailed Information
//
// Data is loaded automatically from
// a CSV file and stored as objects.
// =======================================


// ArrayList used to store all Observation objects.
// Each Observation represents one AI interaction.
ArrayList<Observation> observations;

// Stores the CSV dataset after loading.
Table dataTable;


// =======================================
// SETUP
//
// Runs once when the program starts.
//
// Creates the observations ArrayList
// and loads the CSV dataset.
// =======================================

void setup()
{
  size(1200, 800);

  observations = new ArrayList<Observation>();

  loadCSVData();
}


// =======================================
// DRAW
//
// Runs continuously.
//
// Draws the galaxy background,
// title, legend and all observations.
// =======================================

void draw()
{
  background(0);

  drawBackgroundStars();

  drawTitle();

  drawLegend();

  // Loop through every Observation object
  // and display it on screen.
  for (Observation obs : observations)
  {
    obs.display();
  }
}


// =======================================
// LOAD CSV DATA
//
// Loads the dataset from a CSV file.
//
// Each row is converted into an
// Observation object and added
// to the observations ArrayList.
//
// This allows the visualisation to
// automatically update if the dataset
// changes.
// =======================================

void loadCSVData()
{
  dataTable =
    loadTable(
      "DearData_AI_Usage7.csv",
      "header"
    );

  if (dataTable == null)
  {
    println("CSV file not found.");
    return;
  }

  println(
    "Rows Loaded: "
    + dataTable.getRowCount()
  );

  float centreX = width / 2;
  float centreY = height / 2;

  // Loop through every row in the CSV file
  for (TableRow row : dataTable.rows())
  {
    String tool =
      row.getString("Tool").trim();

    String category =
      row.getString("Activity Type").trim();

    int duration =
      row.getInt("Duration (Mins)");

    int usefulness =
      row.getInt("Helpfulness");

    // Generate a random angle around
    // the centre of the galaxy.

    float angle =
      random(TWO_PI);

    // Use usefulness to influence
    // distance from the centre.
    //
    // More useful interactions
    // appear closer to the centre.

    float distance =
      map(
        usefulness,
        1,
        5,
        500,
        100
      );

    // Add randomness to create
    // a more natural galaxy layout.

    distance += random(-250,250);

    float x =
      centreX +
      cos(angle) * distance;

    float y =
      centreY +
      sin(angle) * distance;

    // Keep all stars visible
    // within the sketch window.

    x = constrain(
      x,
      120,
      width - 120
    );

    y = constrain(
      y,
      120,
      height - 120
    );

    // Create an Observation object
    // and add it to the ArrayList.

    observations.add(
      new Observation(
        tool,
        category,
        duration,
        usefulness,
        x,
        y
      )
    );
  }
}


// =======================================
// BACKGROUND STARS
//
// Draws decorative stars to create
// a galaxy effect.
// =======================================

void drawBackgroundStars()
{
  fill(255,255,255,40);

  for(int i = 0; i < 150; i++)
  {
    circle(
      random(width),
      random(height),
      random(1,3)
    );
  }
}


// =======================================
// TITLE
//
// Displays the project title and
// number of observations collected.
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
    "119 Recorded AI Interactions",
    20,
    60
  );
}


// =======================================
// LEGEND
//
// Explains what each colour
// represents.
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
  text("Red = Video Generation",20,220);
  text("Cyan = Productivity",20,240);
  text("White = Writing",20,260);
}


// =======================================
// OBSERVATION CLASS
//
// A class is a blueprint for objects.
//
// Each Observation object stores
// information about one AI interaction.
//
// Responsibilities:
// - Store observation data
// - Draw the star
// - Show hover information
// =======================================

class Observation
{
  String tool;
  String category;

  int duration;
  int usefulness;

  float x;
  float y;


  // =====================================
  // CONSTRUCTOR
  //
  // Called whenever a new Observation
  // object is created.
  // =====================================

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


  // =====================================
  // DISPLAY METHOD
  //
  // Draws the observation as a star.
  //
  // Size  = Duration
  // Colour = Category
  //
  // Also checks if the user is hovering
  // over the observation.
  // =====================================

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


  // =====================================
  // COLOUR ENCODING
  //
  // Assigns colours based on
  // activity category.
  //
  // Helps reveal patterns in
  // AI usage behaviour.
  // =====================================

  void setColour()
  {
    String cat =
      category.trim();

    if(cat.equalsIgnoreCase("Study"))
    {
      fill(0,100,255);
    }

    else if(cat.equalsIgnoreCase("Coding"))
    {
      fill(0,255,100);
    }

    else if(cat.equalsIgnoreCase("Definition"))
    {
      fill(255,255,0);
    }

    else if(cat.equalsIgnoreCase("Research"))
    {
      fill(180,0,255);
    }

    else if(cat.equalsIgnoreCase("Image Generation"))
    {
      fill(255,100,200);
    }

    else if(cat.equalsIgnoreCase("Video Generation"))
    {
      fill(255,0,0);
    }

    else if(cat.equalsIgnoreCase("Shopping"))
    {
      fill(255,150,0);
    }

    else if(cat.equalsIgnoreCase("Productivity"))
    {
      fill(0,255,255);
    }

    else if(cat.equalsIgnoreCase("Planning"))
    {
      fill(0,200,100);
    }

    else if(cat.equalsIgnoreCase("Entertainment"))
    {
      fill(255,0,255);
    }

    else if(cat.equalsIgnoreCase("Writing"))
    {
      fill(255);
    }

    else
    {
      fill(180);
    }
  }


  // =====================================
  // HOVER INFORMATION
  //
  // Displays detailed information
  // when the mouse moves over a star.
  //
  // Shows:
  // - Tool
  // - Category
  // - Duration
  // - Usefulness
  // =====================================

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
