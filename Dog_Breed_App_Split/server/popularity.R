# DOG BREED POPULARITY SLIDER
# slider feature showing the top 10 most popular dog breeds each year - x axis shows year, y axis shows breed rank

#Packages for popularity slider 
library(ggplot2)
library(stringr)

output$breed_plot <- renderPlot({
  all_breeds <- sort(names(breed_pal))   # every breed that is ever in the top 10
  
  # one row per breed; breeds outside this year's top 10 get a bar height of 0
  d <- tibble(Breed = factor(all_breeds, levels = all_breeds)) %>%
    left_join(
      breed_top10 %>%
        filter(year == input$breed_year) %>%
        mutate(Breed = factor(Breed, levels = all_breeds)) %>%
        select(Breed, rank),
      by = "Breed"
    ) %>%
    mutate(height = ifelse(is.na(rank), 0, 11 - rank),   # rank 1 = tallest bar
           label  = ifelse(is.na(rank), "", paste0("#", rank)))
  
  ggplot(d, aes(x = Breed, y = height, fill = Breed)) +
    geom_col(width = 0.7) +
    geom_text(aes(label = label), vjust = -0.5, fontface = "bold", size = 5) +
    scale_y_continuous(breaks = 0:10,
                       labels = c("", paste0("#", 10:1)),   # axis reads as rank
                       limits = c(0, 11)) +
    scale_fill_manual(values = breed_pal) +
    labs(x = "Dog Breed", y = "Dog Breed Popularity Rank",
         title = paste("Top 10 most popular breeds,", input$breed_year)) +
    theme_minimal(base_size = 14) +
    theme(panel.grid.minor = element_blank(),
          panel.grid.major.x = element_blank(),
          axis.title = element_text(face = "bold"),
          axis.text  = element_text(face = "bold"),
          axis.text.x = element_text(angle = 45, hjust = 1),
          plot.title = element_text(face = "bold", hjust = 0.5),
          legend.position = "none")
})


