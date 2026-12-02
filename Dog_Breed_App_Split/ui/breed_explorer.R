      tabItem(
        tabName = "breed_explorer",
        
        h1("Breed Explorer"),
        
        # Short instructions
        p("Select a breed below to explore its characteristics."),
        
        # Dropdown menu containing all dog breeds
        selectInput(
          inputId = "selected_breed",
          label = "Choose a breed:",
          choices = sort(dog_data_clean$name)
        ),
        
        # BREED PROFILE CARD --------------------------------------------
        
        # Create one container for the photo and breed information.
        # The class lets us style this specific container in CSS.
        
        div(
          class = "breed-profile-card",
          
          # Create a responsive two-column layout.
          fluidRow(
            
            # LEFT COLUMN: BREED PHOTO ----------------------------------
            
            # On smaller screens, the photo takes up the full width.
            # On larger screens, it takes up 5 of the 12 columns.
            
            div(
              class = "col-xs-12 col-md-5 breed-photo-column",
              
              # Display the selected breed's photo
              uiOutput("breed_image"),
              
              # Allow users to enlarge the photo
              actionButton(
                inputId = "view_photo",
                label = "View Full Photo",
                icon = icon("expand"),
                class = "breed-photo-button"
              )
            ),
            
            # RIGHT COLUMN: BREED INFORMATION ---------------------------
            
            # Use the remaining 7 columns for breed information.
            # On smaller screens, this appears below the photo.
            
            div(
              class = "col-xs-12 col-md-7 breed-info-column",
              
              # Small introductory label above the breed name
              div(
                class = "breed-eyebrow",
                "MEET THE BREED"
              ),
              
              # Dynamically display the selected breed's name
              h2(
                class = "breed-profile-title",
                textOutput("breed_name")
              ),
              
              # Add a subtle divider
              tags$hr(),
              
              # Breed description
              h4("About the Breed"),
              
              div(
                class = "breed-profile-description",
                textOutput("breed_description")
              ),
              
              # Breed temperament
              h4("Temperament"),
              
              div(
                class = "breed-temperament",
                textOutput("breed_temperament")
              )
            )
          )
        ),
        
        
        # Quick facts section
        h3("Quick Facts"),
        
        # Bootstrap responsive classes:
        # col-xs-12 = full width on very small screens
        # col-sm-6  = half width on small screens
        # col-md-6  = half width on medium screens
        # col-lg-3  = quarter width on large screens
        
        fluidRow(
          
          div(
            class = "col-xs-12 col-sm-6 col-md-6 col-lg-3",
            valueBoxOutput("breed_group_box", width = 12)
          ),
          
          div(
            class = "col-xs-12 col-sm-6 col-md-6 col-lg-3",
            valueBoxOutput("breed_lifespan_box", width = 12)
          ),
          
          div(
            class = "col-xs-12 col-sm-6 col-md-6 col-lg-3",
            valueBoxOutput("breed_weight_box", width = 12)
          ),
          
          div(
            class = "col-xs-12 col-sm-6 col-md-6 col-lg-3",
            valueBoxOutput("breed_height_box", width = 12)
          )
          
        )
       
)
      
      
      