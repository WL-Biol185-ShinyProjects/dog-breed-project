# DOG BREED POPULARITY SLIDER
# slider feature showing the top 10 most popular dog breeds each year - x axis shows year, y axis shows breed rank

#Packages for popularity slider 
library(ggplot2)
library(stringr)

output$breed_plot <- renderPlot({
  d <- filter(breed_top10, year <= input$breed_year)
  
  # popularity plot specifications 
  ggplot(d, aes(x = year, y = rank, colour = Breed)) +
    geom_line(aes(group = grp), linewidth = 2.5) +
    geom_point(size = 4) +
    scale_x_continuous(breaks = breed_years,
                       limits = c(min(breed_years), max(breed_years))) +
    scale_y_reverse(breaks = 1:10, limits = c(10.5, 0.5)) +   # rank 1 at the top
    scale_colour_manual(values = breed_pal, name = "Breed") +
    labs(x = "Year", y = "Dog Breed Popularity Rank") +        # x axis and y axis labels
    theme_minimal(base_size = 14) +
    theme(panel.grid.minor = element_blank(),
          axis.title = element_text(face = "bold"),            # bold axis text
          axis.text  = element_text(face = "bold"),            # bold axis text
          legend.title = element_text(face = "bold"))
})

