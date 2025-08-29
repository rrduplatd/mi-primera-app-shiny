# Cargar la librería Shiny
library(shiny)

# Definir la Interfaz de Usuario (UI)
ui <- fluidPage(
  titlePanel("Mi Primera Aplicación de Datos"),
  sidebarLayout(
    sidebarPanel(
      sliderInput("bins",
                  "Número de bins:",
                  min = 1,
                  max = 50,
                  value = 30)
    ),
    mainPanel(
      plotOutput("distPlot")
    )
  )
)

# Definir la lógica del Servidor
server <- function(input, output) {
  output$distPlot <- renderPlot({
    x    <- faithful[, 2]
    bins <- seq(min(x), max(x), length.out = input$bins + 1)
    hist(x, breaks = bins, col = '#ff9900', border = 'white',
         xlab = 'Tiempo de espera entre erupciones (en mins)',
         main = 'Histograma de tiempos de espera')
  })
}

# Ejecutar la aplicación
shinyApp(ui = ui, server = server)