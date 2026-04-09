invest_info <- dbGetQuery(con, 'SELECT * FROM "INS".invest_info;')
output$invest_table <- renderReactable(
  reactable(invest_info,
            pagination = T,
            paginationType = "jump",
            defaultPageSize = 5,
            highlight = T,
            style = list(
              maxHeight = "1000px",
              overflowY = "auto",
              overflowX = "auto"
            ))
)