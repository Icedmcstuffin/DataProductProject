#
# This is the user-interface definition of a Shiny web application. You can
# run the application by clicking 'Run App' above.
#

#

library(shiny)

# Define UI for application that draws a histogram
fluidPage(

    # Application title
    titlePanel("Draws a histogram of given number of values from a binomial distribution of size 20k and probability of 50%."),

    # Sidebar with a slider input for sample size
    sidebarLayout(
        sidebarPanel(
            sliderInput("samples",
                        "Sample Size:",
                        min = 1,
                        max = 100000,
                        value = 50)
        ),

        # Show a plot of the generated distribution
        mainPanel(
            plotOutput("distPlot")
        )
    )
)
