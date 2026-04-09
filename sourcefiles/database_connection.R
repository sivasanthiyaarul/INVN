con <- dbConnect(
  RPostgres::Postgres(),
  dbname = "NASINS",     # database name
  host = "localhost",
  port = 5432,
  user = "NavSan",
  password = "Navesiva*231"
)