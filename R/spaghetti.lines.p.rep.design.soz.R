#' spaghetti lines for a p-rep design layout (within-each-site)
#' Modified from Claudio's effort for xyplot() (claude-ai pro)
#' @param dat A data frame with the factors Row, Column, Entry, and colour.entry (character)
#' @param main.title A character
#' @param sub.title A character
#' @param topLHcorner Default Numeric vector (row,column) eg c(10,6). Can be NULL
#' @param colour.lines A character of length 2, Default (blue,forestgreen)
#'  for choosing what colour to use for lines emanating from top LH corner,
#'   second colour is for other lines not emanating from topLH corner
#' @param border.colour A character. Used to colour the border around topLH corner. Default blue.
#' @return A figure using lattice graphics
#' @export
#' @examples
#' library(lattice)
#' library(sommarioz)
#' dat <- JAC12463.eg3
#' dat <- dat[dat$colour.entry == "black", ]   # duplicated entries only
#' dat <- droplevels(dat)                      # keep only the Entries left
#' ## An Entry is blue if either of its duplicate emanates from the top-left corner
#' # For example, 10 rows x 6 columns
#' ## Spaghetti plot: one line per Entry joining its two plots in the Row x Column layout.
#' ## Row 1 is drawn at the top (ylim reversed),
#' # so it reads like the field/table.
#' fig1 <- spaghetti.lines.p.rep.design.soz(dat,main.title=
#' "JAC12463 example 3 duplicates only")
#' \dontrun{
#' ## Vector SVG, for HTML books
#' svglite::svglite("fig1.svg", width = 6, height = 6)
#' print(fig1); dev.off()
#' ## for PDF books
#' cairo_pdf("fig1.pdf", width = 6, height = 6)
#' print(fig1)
#' dev.off()
#' }
spaghetti.lines.p.rep.design.soz<-
  function( dat,
    main.title="",sub.title="",
    topLHcorner=c(10,6),
    colour.lines=c("blue","forestgreen"),
    border.colour="blue")
    {

  #with Claudio (claude-ai pro help)
  ## Spaghetti plot: one line per Entry joining its two plots in the Row x Column layout.
  ## Row 1 is drawn at the top (ylim reversed),
  # so it reads like the field/table.
  #trellis.par.set(fontsize = list(text = 14, points = 10))

  dat$row    <- as.numeric(as.character(dat$Row))     # factor -> its label as a number
  dat$column <- as.numeric(as.character(dat$Column))
  maxrow <- max(dat$row)
  maxcolumn <- max(dat$column)
  maxrowplus <- maxrow+0.5
  maxcolumnplus <- maxcolumn+0.5
  if(!is.null(topLHcorner)){topRows<- topLHcorner[1]
  topColumns <- topLHcorner[2]
  topRowsplus <- topRows+0.5
  topColumnsplus <- topColumns+0.5

  }
  #assuming entries in topLH corner eg 10x6 to be blue
  blue.entries <- unique(
   as.character( dat$Entry)[dat$row <= topRows &
                              dat$column <= topColumns])
  dat$colour.entry <- ifelse(as.character(dat$Entry) %in% blue.entries, colour.lines[1],
                          colour.lines[2])
  entry.col <- dat$colour.entry[match(levels(dat$Entry), dat$Entry)]

  fig1 <- lattice::xyplot(row ~ column, data = dat,
               groups = dat$Entry,
               type = "l",    #lines only, no points
               aspect=1,        # square area
               col = entry.col,   # one colour per Entry (level order)
               lwd = 1,
               xlim = c(0,maxcolumn+1), ylim = c(maxrow+1, 0),
               scales = list(x = list(at = c(1:maxcolumn)),
                                      y = list(at = c(1:maxrow))) ,
               xlab = "Column", ylab = "Row",
               main = main.title,sub=sub.title,
               panel = function(x, y, ...) {
                 lattice::panel.abline(h = 1:25, v = 1:12, col = "grey92")   # cell grid
                 if(!is.null(topLHcorner)){
                   lattice::panel.rect(0.5, topRowsplus, topColumnsplus,
                              0.5, border = border.colour, lty = 2)}  # top-left corner block
                 lattice::panel.superpose(x, y, ...)
                 ## label BOTH ends of every line with its Entry, in the line's colour
                 lattice::panel.text(dat$column, dat$row,
                            labels = as.character(dat$Entry),
                            pos = 4, offset = 0.3, cex = 0.8,
                            col = dat$colour.entry)
               })
}#end of function

