#
# This is a Shiny web application. You can run the application by clicking
# the 'Run App' button above.
#
# Find out more about building applications with Shiny here:
#
#    https://shiny.posit.co/
#

library(shiny)
library(Lab1KorbDSA5403)
library(IntegralOfDensity)

ui <- fluidPage(

  titlePanel("Interactive Normal Density Integral"),

  sidebarLayout(
    sidebarPanel(
      sliderInput("meanval",
                  "Mean (μ):",
                  min = -5, max = 5, value = 0, step = 0.1),

      sliderInput("sdval",
                  "Standard Deviation (σ):",
                  min = 0.1, max = 5, value = 1, step = 0.1)
    ),

    mainPanel(
      plotOutput("integralPlot")
    )
  )
)

server <- function(input, output) {

  output$integralPlot <- renderPlot({
    IntegralOfDensity::integralBayes(
      meanval = input$meanval,
      sdval   = input$sdval
    )
  })
}

shinyApp(ui = ui, server = server)
