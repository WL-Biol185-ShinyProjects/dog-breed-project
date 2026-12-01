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
           legend.position = "none")
})

output$breed_legend <- renderUI({
  div(
    style = "box-sizing:border-box; width:100%; margin-top:10px; border:2px solid #75462F; border-radius:10px; padding:12px 16px; background:white; color:#202124;",
    h4("Dog Breeds", style = "font-weight:bold; margin-top:0; color:#202124;"),
    div(
      style = "display:grid; grid-template-columns:repeat(auto-fill, minmax(190px, 1fr)); gap:6px 16px;",
      lapply(sort(names(breed_pal)), function(b) {
        div(
          style = "display:flex; align-items:center;",
          span(style = paste0("display:inline-block; flex:0 0 28px; height:5px; border-radius:3px; margin-right:8px; background:", breed_pal[[b]], ";")),
          b
        )
      })
    )
  )
})