#
# This is a Shiny web application. You can run the application by clicking
# the 'Run App' button above.
#
# Find out more about building applications with Shiny here:
#
#    https://shiny.posit.co/
#

library(shiny)

likes_data <- tibble(
  aspect = c("Convenience", "Speed", "Interacting with people", "Up to date", "Other", "Don't know"),
  percentage = c(20, 9, 6, 5, 4, 32)
)

preferences_data <- tibble(
  information_type = c("In-depth info", "Basic facts", "Breaking news", "Impacts me", "Opinions"),
  News_Outlets = c(45, 39, 34, 31, 22),
  Social_Media = c(11, 14, 21, 15, 22))

ui <- fluidPage(
  titlePanel("Pew Research News Dashboard"),
  tabsetPanel(tabPanel("Social Media Likes",
             sidebarLayout(
               sidebarPanel(
                 helpText("This tab displays what users like about getting news on social media.")),
               mainPanel(
                 plotOutput("likesPlot"),
                 tableOutput("likesTable")))),
    tabPanel("Source Preferences",
             sidebarLayout(
               sidebarPanel(selectInput("source_choice", "Choose Source:",
                             choices = c("News Outlets" = "News Outlets", 
                                         "Social Media" = "Social Media"))),
mainPanel(plotOutput("prefPlot"),tableOutput("prefTable"))))))
server <- function(input, output) {
  output$likesPlot <- renderPlot({
    ggplot(likes_data, aes(x = reorder(aspect, percentage), y = percentage)) +
      geom_col(fill = "plum") +
      coord_flip() +
      labs(title = "What Users Like in 2023", x = NULL, y = "Percentage") +
      theme_minimal()})
  output$likesTable <- renderTable({
    likes_data})
  output$prefPlot <- renderPlot({
    selected_col <- input$source_choice
    ggplot(preferences_data, aes(x = information_type, y = .data[[selected_col]])) +
      geom_col(fill = "lightpink") +
      coord_flip() +
      labs(title = paste("Preferences for", selected_col), x = NULL, y = "Percentage") +
      theme_minimal()})
  output$prefTable <- renderTable({
    preferences_data})}

shinyApp(ui = ui, server = server)