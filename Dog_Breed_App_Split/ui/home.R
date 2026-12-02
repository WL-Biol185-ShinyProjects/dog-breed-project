
tabItem(
  tabName = "home",
  
  # CUSTOM HOMEPAGE STYLING
  tags$style(HTML("
    .home-title {
      text-align: center;
      font-size: 34px;
      font-weight: bold;
      margin-bottom: 20px;
    }

    .home-intro {
      text-align: center;
      font-size: 17px;
      margin: 15px 40px 25px 40px;
    }

    .home-text {
      font-size: 16px;
      line-height: 1.8;
      text-align: justify;
      margin: 20px 10px;
    }

    .home-image {
      width: 100%;
      height: 350px;
      object-fit: contain;
      border-radius: 10px;
      margin-bottom: 15px;
      background-color: white;
    }
    
.heart-image {
  display: block;
  width: 100%;
  height: 350px;
  object-fit: cover;
  border-radius: 10px;
  margin: 0 auto 15px;
}

    .hero-image {
      width: 100%;
      max-height: 400px;
      object-fit: cover;
      border-radius: 12px;
      margin-bottom: 20px;
    }

    .gallery {
      display: flex;
      overflow-x: auto;
      gap: 20px;
      padding: 15px 5px;
      scroll-snap-type: x mandatory;
    }

    .gallery-card {
      flex: 0 0 240px;
      scroll-snap-align: start;
      text-align: center;
    }

    .gallery-card img {
      width: 100%;
      height: 190px;
      object-fit: cover;
      border-radius: 10px;
    }

    .gallery-caption {
      font-size: 14px;
      padding: 10px;
    }

    .home-closing {
      text-align: center;
      font-size: 22px;
      font-weight: bold;
      padding: 25px;
    }
  ")),
  
  # TITLE
  h1(class = "home-title", "Welcome to Our Dog Breed Explorer!"),
  
  p(
    class = "home-intro",
    "Made by four dog-loving seniors enrolled in an introductory
    data science course at Washington and Lee University, this app
    seeks to provide users a fun way to interact with data regarding dogs."
  ),
  
  # MAIN DOG IMAGE
  
  #divide website into 12 column grid
  fluidRow(
  #create a column
    column(
  #make image take up whole width
      width = 12,
      tags$img(
  #where to find image
        src = "home/wolfpug.png",
  #connects to styling if necessary
        class = "hero-image",
  #for accessibility, also shos in place if image if not loading
        alt = "Wolf Face vs. Pug Face"
      )
    )
  ),
  
  # DOMESTICATION SECTION
  h2("The History of Dogs"),
  
  #new line of writing
  p(
    class = "home-text",
    "Dogs (Canis familiaris) were the first species to be
    domesticated by humans, preceding even the advent of agriculture!
    Domestication is the process through which humans modify
    physiological and behavioral traits of a species by selectively
    breeding its members. With some archaeological suggestions of
    earlier domestication, a burial dated at 12,000 years before
    present (BP) from the Ain Mallaha site contained a human skeleton
    cuddled with a dog's skeleton. This site was inhabited by a
    hunter-gatherer population that buried their deceased in tombs."
  ),
  
  p(
    class = "home-text",
    "Descendants from the wolf, dogs' mitochondrial DNA differs
    only 2% from the wolf's, which differs 7.5% from coyotes!
    Human interference in breeding to have dogs suited for different
    roles has led to the modern recognition of more than 400 dog
    breeds. Further, our domestication has led to their evolved
    ability to process starches better than their carnivorous
    ancestor and resultantly gain adequate nutrition from a kibble diet!"
  ),
  
  # GRAPHS
  fluidRow(
    column(
      width = 12,
      tags$img(
        src = "home/k.png",
        class = "heart-image",
        alt = "Maltase and Amylase Activity in Wolves and Dogs",
        style = "
        display: block;
        width: 100%;
        max-width: 1200px;
        height: auto;
        margin-left: auto;
        margin-right: auto;
      "
      )
    )
  ),
   
  
  # STARCH DIGESTION SECTION
  
  p(
    class = "home-text",
  #bold writing
    tags$strong( "Figure 1. Maltase and Amylase Activity in Wolves and Dogs"),
    
    p(
      class = "home-text",
      
      tags$strong("a."),
      "Dogs (red) generally exhibit greater MGAM mRNA expression levels than wolves 
      (blue). MRNA provides instructions for protein production. MGAM mRNA, 
      specifically, can be translated into the protein, maltase-glucoamylase (MGAM).",
      
      tags$strong("b."),
      "Dogs (red) generally exhibit greater serum MGAM activity. 
      MGAM completes the second step of starch breakdown.",
      
      "Together, these figures indicate that natural selection favored better 
      starch processing in dogs. Thanks to some powerful enzymes, your furry 
      friend can now get the nutrients they need from their daily bowl of kibble.",
      
      tags$strong("c."),
      "The majority of wolves (blue) are clustered 
      around 2 copies of the AMY2B amylase gene, where dogs (red) have a much 
      wider distribution of copies, with a cluster between 8 and 18. This suggests 
      that the average dog has many more copies of the amylase gene than the average wolf. 
      Genes contain the basic information needed to produce proteins, in this case amylase.",
      
      tags$strong("d."),
      "Pancreatic mRNA expression of the amylase gene is depicted. MRNA provides chemical 
      instructions for producing protein, so higher expression levels in all dogs 
      (red) sampled further supports greater amylase expression in dogs.",
      
      tags$strong("e."),
      "This completes the picture, as dogs (red) exhibit universally higher 
      blood amylase activity. Higher amylase activity means dogs have greater capacity to process starch."
    ),
  
  # GIF
  fluidRow(
    column(
      width = 8,
      offset = 2,
      tags$img(
        src = "home/bowl.gif",
        style = "width:100%; border-radius:12px; margin:15px 0;",
        alt = "Dog Rushing to Food Bowl Gif"
      )
    )
  ),
  
  # PHOTO CAROUSEL / HORIZONTAL GALLERY
  
  div(
    class = "gallery",
    
    # CARD 1
    div(
      class = "gallery-card",
      tags$img(
        src = "home/huntdog.jpg",
        alt = "Museum Model of Jōmon Hunt"
      ),
      p(
        class = "gallery-caption",
        "Above is a Jōmon hunt reconstructed by the Niigata Prefectural Museum of
        History.The Jōmon inhabited the Japanese archipelago from 16000–2400 BP.
        Archaeologists have discovered dog bone burials here dated to
        around 9000 BP, with the remains surrounded by shells similar to
        those surrounding human burials from the same time and location."
      )
    ),
    
    # CARD 2
    div(
      class = "gallery-card",
      tags$img(
        src = "home/bronzeJhunt.jpg",
        alt = "Bronze Bell of Jōmon Hunt"
      ),
      p(
        class = "gallery-caption",
        "Bronze bell depicting a Jōmon hunt with dogs from 2500 BP,
        located in the Tokyo National Museum."
      )
    ),
    
    # CARD 3
    div(
      class = "gallery-card",
      tags$img(
        src = "home/renaissance dog.jpg",
        alt = "Las Meninas"
      ),
      p(
        class = "gallery-caption",
        "Diego Vélazquez's 1656 renaissance painting featuring a dog, titled Las
        Meninas, located in the Museo Nacional del Prado in Madrid, Spain."
      )
    ),
    
    # CARD 4
    div(
      class = "gallery-card",
      tags$img(
        src = "home/dogpull.jpeg",
        alt = "Dog Pulling Child in Wagon"
      ),
      p(
        class = "gallery-caption",
        "Antique photo from the early 18th century depicting a dog
        harnessed for play."
      )
    ),
    
    # CARD 5
    div(
      class = "gallery-card",
      tags$img(
        src = "home/blonde.jpg",
        alt = "Reese Witherspoon Holding a Chihuahua"
      ),
      p(
        class = "gallery-caption",
        "Reese Witherspoon holding a chihuahua in a matching pink sweater
        in the 2001 film, Legally Blonde."
      )
    )
  ),
  
  # CLOSING
  p(
    class = "home-closing",
    "We hope that you enjoy exploring our website!"
  )
)
)
