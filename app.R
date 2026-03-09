library(shiny)
library(DBI)
library(RPostgres)
library(dplyr)
library(dotenv)

dotenv::load_dot_env(".env")

ui <- fluidPage(
  titlePanel("Park Trail Condition Tracker"),
  
  sidebarLayout(
    sidebarPanel(
      selectInput(
        "park",
        "Select Park",
        choices = c(
          "Buttermilk Falls State Park",
          "Taughannock Falls State Park",
          "Robert H. Treman State Park",
          "Watkins Glen State Park"
        )
      ),
      
      textInput("trail", "Trail Name"),
      
      selectInput(
        "condition",
        "Condition Level",
        choices = c("Good", "Muddy", "Flooded", "Closed")
      ),
      
      numericInput(
        "hazards",
        "Hazard Count",
        value = 0,
        min = 0
      ),
      
      textInput("notes", "Notes"),
      
      dateInput(
        "date",
        "Report Date",
        value = Sys.Date()
      ),
      
      actionButton("submit", "Submit Report")
    ),
    
    mainPanel(
      h3("Summary"),
      tableOutput("summary_table"),
      
      br(),
      
      h3("Recent Reports"),
      tableOutput("recent")
    )
  )
)

server <- function(input, output, session) {
  
  refresh_now <- reactiveVal(Sys.time())
  
  observeEvent(input$submit, {
    
    con <- dbConnect(
      RPostgres::Postgres(),
      host = Sys.getenv("SUPABASE_HOST"),
      port = as.integer(Sys.getenv("SUPABASE_PORT")),
      dbname = Sys.getenv("SUPABASE_DB"),
      user = Sys.getenv("SUPABASE_USER"),
      password = Sys.getenv("SUPABASE_PASSWORD"),
      sslmode = "require"
    )
    
    dbExecute(
      con,
      "
      INSERT INTO trail_reports
      (park_name, trail_name, condition_level, issue_notes, hazard_count, report_date)
      VALUES ($1, $2, $3, $4, $5, $6)
      ",
      params = list(
        input$park,
        input$trail,
        input$condition,
        input$notes,
        input$hazards,
        as.character(input$date)
      )
    )
    
    dbDisconnect(con)
    
    showNotification("Report submitted.", type = "message")
    refresh_now(Sys.time())
  })
  
  report_data <- reactive({
    refresh_now()
    
    con <- dbConnect(
      RPostgres::Postgres(),
      host = Sys.getenv("SUPABASE_HOST"),
      port = as.integer(Sys.getenv("SUPABASE_PORT")),
      dbname = Sys.getenv("SUPABASE_DB"),
      user = Sys.getenv("SUPABASE_USER"),
      password = Sys.getenv("SUPABASE_PASSWORD"),
      sslmode = "require"
    )
    
    data_recent <- dbGetQuery(
      con,
      "
      SELECT
        park_name,
        trail_name,
        condition_level,
        hazard_count,
        report_date
      FROM trail_reports
      ORDER BY report_id DESC
      LIMIT 10
      "
    )
    
    dbDisconnect(con)
    
    data_recent
  })
  
  all_data <- reactive({
    refresh_now()
    
    con <- dbConnect(
      RPostgres::Postgres(),
      host = Sys.getenv("SUPABASE_HOST"),
      port = as.integer(Sys.getenv("SUPABASE_PORT")),
      dbname = Sys.getenv("SUPABASE_DB"),
      user = Sys.getenv("SUPABASE_USER"),
      password = Sys.getenv("SUPABASE_PASSWORD"),
      sslmode = "require"
    )
    
    data_all <- dbGetQuery(con, "SELECT * FROM trail_reports")
    
    dbDisconnect(con)
    
    data_all
  })
  
  output$summary_table <- renderTable({
    data_all <- all_data()
    
    data.frame(
      Total_Reports = nrow(data_all),
      Closed_Trails = sum(data_all$condition_level == "Closed", na.rm = TRUE),
      Avg_Hazards = round(mean(data_all$hazard_count, na.rm = TRUE), 2)
    )
  }, rownames = FALSE)
  
  output$recent <- renderTable({
    report_data()
  }, rownames = FALSE)
}

shinyApp(ui = ui, server = server)

