tabItem(tabName = "homepage",
        fluidRow(box(title = "Investment Table", solidHeader = F,status = "danger",width = 12,collapsible = F,
                     id = "investable",height = 650,
                     fluidRow(column(12,reactableOutput("invest_table")))))
        ) # tabItem ends here