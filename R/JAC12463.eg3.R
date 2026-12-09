#' JAC12463.eg3 p-rep design
#'
#' @format A data frame with 24 rows and 5 variables:
#' \describe{
#'   \item{Entry}{Entry code (factor)}
#'   \item{Row}{Row number (factor)}
#'   \item{Column}{Column number (factor)}
#'   \item{colour.entry}{colour to use for text in cell}
#' }
#'
#' @source \insertRef{piepho2021generating}{sommarioz}
#' The article is open access and distributed under the Creative Commons
#'   Attribution 4.0 International licence (CC BY 4.0,
#'   \url{https://creativecommons.org/licenses/by/4.0/}). The data are
#'   reproduced here under the terms of that licence.
#'   Changes made: The matrix is converted into a data
#'   frame with the variables defined above.
#' @examples
#' # check A-efficiency of the design as per paper, should be 0.411
#' library(dae)
#' str(JAC12463.eg3)
#' unit.trt.canon <- dae::designAnatomy(formulae =
#'   list(unit=~ Row+Column+Row:Column, trt=~ Entry),
#'   data = JAC12463.eg3)
#' summ1<- summary(unit.trt.canon, which.criteria = c("aeff","eeff","order"))
#' summ2 <- summary(unit.trt.canon, which.criteria = c("aeff","eeff","order"), labels.swap = TRUE)
#' print(summ1)
#' print(summ2)
#'
#' #graph duplicates only with a spaghetti plot
#' #to show issue as per case-study 1 report
#' #in Biometry: The 5Rs e-book
#' library(lattice)
#' library(sommarioz)            # provides the JAC12463.eg3 data
#'
#' dat <- JAC12463.eg3
#' dat <- dat[dat$colour.entry == "black", ]   # duplicated entries only
#' dat <- droplevels(dat)                      # keep only the Entries left (36, not 253)
#' dat$row    <- as.numeric(as.character(dat$Row))     # factor -> its label as a number
#' dat$column <- as.numeric(as.character(dat$Column))
#'
#' ## An Entry is blue if either of its plots is in the top-left 10 rows x 6 columns
#' blue.entries <- unique(dat$Entry[dat$row <= 10 & dat$column <= 6])
#' dat$colour.entry <- ifelse(dat$Entry %in% blue.entries, "blue", "forestgreen")
#'
#' ## One colour per Entry, in the order of levels(dat$Entry): this is what groups= needs
#' entry.col <- dat$colour.entry[match(levels(dat$Entry), dat$Entry)]
#'
#' ## Spaghetti plot: one line per Entry joining its two plots in the Row x Column layout.
#' ## Row 1 is drawn at the top (ylim reversed), so it reads like the field/table.
#' fig1 <- xyplot(row ~ column, data = dat,
#'                groups = Entry,
#'                type = "l",                     # lines only, no points
#'                col = entry.col,                # one colour per Entry (level order)
#'                lwd = 1,
#'                xlim = c(0.5, 12.5), ylim = c(25.5, 0.5),
#'                scales = list(x = list(at = 1:12), y = list(at = 1:25)),
#'                xlab = "Column", ylab = "Row",
#'                main = "JAC12463 eg 3 - duplicates only",
#'                panel = function(x, y, ...) {
#'                  panel.abline(h = 1:25, v = 1:12, col = "grey92")   # cell grid
#'                  panel.rect(0.5, 10.5, 6.5, 0.5, border = "blue", lty = 2)  #' top-left 10 x 6 block
#'                  panel.superpose(x, y, ...)
#'                  ## label BOTH ends of every line with its Entry, in the line's colour
#'                  panel.text(dat$column, dat$row, labels = as.character(dat$Entry),
#'                             pos = 4, offset = 0.3, cex = 0.6,
#'                             col = dat$colour.entry)
#'                })
#'
#' \dontrun{print(fig1) }
"JAC12463.eg3"
