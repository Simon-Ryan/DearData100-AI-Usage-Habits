// =======================================
// AI Galaxy Visualisation
// Dear Data 100 Project
//
// Each Observation object represents
// one AI interaction from my dataset.
//
// Colour = Category
// Size = Duration
// Hover = Display information
// =======================================


// Create three Observation objects
Observation studyStar;
Observation imageStar;
Observation definitionStar;


void setup()
{
  // Create the window
  size(1000,700);

  // ==========================
  // STUDY OBSERVATION
  // ==========================

  studyStar = new Observation();

  studyStar.tool = "Copilot";
  studyStar.category = "Study";

  studyStar.duration = 18;
  studyStar.usefulness = 5;

  studyStar.x = 200;
  studyStar.y = 300;


  // ==========================
  // IMAGE GENERATION OBSERVATION
  // ==========================

  imageStar = new Observation();

  imageStar.tool = "ChatGPT";
  imageStar.category = "Image Generation";

  imageStar.duration = 14;
  imageStar.usefulness = 4;

  imageStar.x = 500;
  imageStar.y = 250;


  // ==========================
  // DEFINITION OBSERVATION
  // ==========================

  definitionStar = new Observation();

  definitionStar.tool = "Gemini";
  definitionStar.category = "Definition";

  definitionStar.duration = 5;
  definitionStar.usefulness = 5;

  definitionStar.x = 750;
  definitionStar.y = 400;
}


void draw()
{
  // Set black galaxy background
  background(0);

  // Draw the title
  drawTitle();

  // Display all observation objects
  studyStar.display();
  imageStar.display();
  definitionStar.display();
}


// =======================================
// Draw Title Method
// =======================================

void drawTitle()
{
  fill(255);

  textSize(20);

  text("AI Usage Galaxy",20,30);
}


// =======================================
// Observation Class
//
// A class is a blueprint for objects.
//
// Each Observation stores information
// about a single AI interaction.
// =======================================

class Observation
{
  // Data from the dataset

  String tool;
  String category;

  int duration;
  int usefulness;

  // Position of the star

  float x;
  float y;


  // =====================================
  // Display Method
  //
  // Draws the observation as a star.
  // =====================================

  void display()
  {
    // Convert duration into star size

    float starSize = duration * 1.5;

    // Choose colour based on category

    if(category.equals("Study"))
    {
      fill(0,100,255);  // Blue
    }
    else if(category.equals("Image Generation"))
    {
      fill(255,100,200); // Pink
    }
    else
    {
      fill(255,255,0); // Yellow
    }

    noStroke();

    // Draw star

    circle(x,y,starSize);


    // Check if mouse is hovering
    // over the star

    if(dist(mouseX,mouseY,x,y) < starSize/2)
    {
      displayInfo();
    }
  }


  // =====================================
  // Display Information Method
  //
  // Shows details about the observation
  // when the user hovers over it.
  // =====================================

  void displayInfo()
  {
    fill(255);

    textSize(12);

    text(tool, x+20, y);

    text(category, x+20, y+15);

    text("Duration: " + duration + " min",
         x+20, y+30);

    text("Usefulness: " + usefulness,
         x+20, y+45);
  }
}
