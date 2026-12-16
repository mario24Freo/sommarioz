#JAC12463.spaghetti.graph.dups.R
# create a spaghetti graph joining the duplicates with lines

library(lattice)
library(sommarioz) # provides the JAC12463.eg3 data
# Script below is with Claudio's help (claude-ai pro)
dat <- JAC12463.eg3
dat <- dat[dat$colour.entry == "black", ]   # duplicated entries only
dat <- droplevels(dat)                      # keep only the Entries left (36, not 253)
dat$row    <- as.numeric(as.character(dat$Row))     # factor -> its label as a number
dat$column <- as.numeric(as.character(dat$Column))

## An Entry is blue if either of its plots is in the top-left
# 10 rows x 6 columns
blue.entries <- unique(dat$Entry[dat$row <= 10 & dat$column <= 6])
dat$colour.entry <- ifelse(dat$Entry %in% blue.entries, "blue", "forestgreen")

## One colour per Entry, in the order of levels(dat$Entry): this is what groups= needs
entry.col <- dat$colour.entry[match(levels(dat$Entry), dat$Entry)]

## Spaghetti plot: one line per Entry joining its two plots in the Row x Column layout.
## Row 1 is drawn at the top (ylim reversed),
# so it reads like the field/table.
#trellis.par.set(fontsize = list(text = 14, points = 10))
fig1 <- xyplot(row ~ column, data = dat,
               groups = Entry,
               type = "l",    #lines only, no points
               aspect=1,                 # square area
               col = entry.col,                # one colour per Entry (level order)
               lwd = 1,
               xlim = c(0,13), ylim = c(26, 0),
               scales = list(x = list(at = 1:12), y = list(at = 1:25)),
               xlab = "Column", ylab = "Row",
               main = "JAC12463 eg 3 - duplicates only",
               panel = function(x, y, ...) {
                 panel.abline(h = 1:25, v = 1:12, col = "grey92")   # cell grid
                 panel.rect(0.5, 10.5, 6.5, 0.5, border = "blue", lty = 2)  # top-left 10 x 6 block
                 panel.superpose(x, y, ...)
                 ## label BOTH ends of every line with its Entry, in the line's colour
                 panel.text(dat$column, dat$row, labels = as.character(dat$Entry),
                            pos = 4, offset = 0.3, cex = 0.8,
                            col = dat$colour.entry)
               })




