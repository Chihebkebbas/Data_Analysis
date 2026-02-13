tab <- read.table("/Users/chihebkebbas/Desktop/L3 - CERI/S6/Analyse de donnée/TP2/crime.dat", dec = ".", row.names = 1)
names(tab) <- c("murder", "rape", "robbery", "assault", "burglary", "larceny", "auto")
boxplot(tab)
