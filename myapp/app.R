library(shiny)

ui <- fluidPage(
  titlePanel("Shinylive R Example"),
  sliderInput("n", "Choose a number", 0, 100, 50),
  textOutput("txt")
)

server <- function(input, output, session) {
  output$txt <- renderText({
    paste("You selected", input$n)
  })
}

shinyApp(ui, server)
