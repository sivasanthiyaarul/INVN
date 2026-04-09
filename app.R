############ Loading libraries ###########################
############ R version 4.5.2 ############################# 

library(shiny)
library(bs4Dash)
library(shinyjs)
library(shinyWidgets)
library(shinyBS)
library(reactable)
library(DBI)
library(RPostgres)


########### UI #########################################

ui <- bs4DashPage(title = "NS Capital", scrollToTop = T, fullscreen = T, help = NULL, dark = NULL,
                  dashboardHeader(
                    title = HTML("<img src = 'ns.png' alt='NS Capital' height = '60px'")
                  ),
                  bs4DashSidebar( id = "sidebar", width = "225px",
                                  sidebarMenu(id = "bsSidebarMenu",
                                              menuItem(
                                                text = "Home",
                                                tabName = "home",
                                                icon=icon("home-user")
                                              )
                                  )#sidebarmenu ends here
                  ), # bs4DashSidebar ends here
                  bs4DashBody(shinyjs::useShinyjs(),
                              #custom.css file
                              tags$link(rel = "stylesheet", type = "text/css", href = "custom.css"),
                              #sourcing ui script
                              source("sourcefiles/home_ui.R")
                  )# dashboard body ends here
) # UI ends here
server <- function(input, output, session){
  #sourcing the server script
  source("sourcefiles/database_connection.R", local = TRUE)
  source("sourcefiles/home_server.R", local = TRUE)
}

shinyApp(ui, server)