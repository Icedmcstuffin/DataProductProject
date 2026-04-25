#
# This is the server logic of a Shiny web application. You can run the
# application by clicking 'Run App' above.
#


library(shiny)

# Define server logic required to draw a histogram
function(input, output, session) {

    output$distPlot <- renderPlot({

        # generate observations based on input$samples from ui.R
        x    <- rbinom(input$samples, size = 20000, prob = 0.5)

        # draw the plot with the specified number of sample size
        hist(x, col = 'darkgray', border = 'white',
             xlab = 'x',
             main = 'Histogram')

    })

}
