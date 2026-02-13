#Analyse de donnée - TP 1
#NOM: KEBBAS.
#Prénom: Chiheb Eddine.




# Création de variables et suites
n <- 15
suite1 <- 1:12
suite2 <- seq(from=1, to=12, by=1)
serie1 <- c(1.2, 36, 5.33, -26.5) 

# Manipulation de vecteurs 
x <- c(2.3, 3.5, 6, 14, 12)
x[c(2,5)]    # Extraire éléments 2 et 5
#Résultat: [1]  3.5 12.0

x[3] <- 35   # Remplacer le 3ème élément
x  # Pour voir le résultat
# [1]  2.3  3.5 35.0 14.0 12.0 


# Lecture des fichiers

tab1 <- read.table("/Users/chihebkebbas/Desktop/table1.txt")
tab2 <- read.table("/Users/chihebkebbas/Desktop/table2.txt", header=TRUE)
tab3 <- read.table("/Users/chihebkebbas/Desktop/table3.txt", dec=",")
tab4 <- read.table("/Users/chihebkebbas/Desktop/table4.txt", sep = ";")
tab5 <- read.csv("/Users/chihebkebbas/Desktop/table5.csv")
tab6 <- read.csv2("/Users/chihebkebbas/Desktop/table6.csv")



data("iris") # Charger les données



str(iris)
#Résultat:
#data.frame':	150 obs. of  5 variables:
# $ Sepal.Length: num  5.1 4.9 4.7 4.6 5 5.4 4.6 5 4.4 4.9 ...
# $ Sepal.Width : num  3.5 3 3.2 3.1 3.6 3.9 3.4 3.4 2.9 3.1 ...
# $ Petal.Length: num  1.4 1.4 1.3 1.5 1.4 1.7 1.4 1.5 1.4 1.5 ...
# $ Petal.Width : num  0.2 0.2 0.2 0.2 0.2 0.4 0.3 0.2 0.2 0.1 ...
# $ Species     : Factor w/ 3 levels "setosa","versicolor",..: 1 1 1 1 1 1 1 1 1 1 ...
names(iris)
#Résultat
#[1] "Sepal.Length" "Sepal.Width"  "Petal.Length" "Petal.Width"  "Species"  

# Différence names/str : str donne plus de détails (structure) 

levels(iris$Species) # Les catégories 
#Résultat: [1] "setosa"     "versicolor" "virginica" 

# Tableaux d'effectifs
summary(iris$Species) 
#Résultat:
#    setosa versicolor  virginica 
#       50         50         50 

table(iris$Species) 
#Résultat:
#    setosa versicolor  virginica 
# summary et table ont le meme résultat



# Graphiques 
pie(table(iris$Species), main="Répartition des espèces")
# Analyse : 
# On voit clairement que la cercle est divisé en 3 parts égales.
# Les 3 espèces (setosa, versicolor, virginica) sont représentées équitablement

barplot(table(iris$Species), main="Effectifs par espèce")
# Analyse :
# Les trois bâtons ont exactement la même hauteur.
# Il y a 50 individus pour chaque catégorie (setosa, versicolor, virginica).





summary(iris$Petal.Length)
#Résultat
#   Min. 1st Qu.  Median    Mean 3rd Qu.    Max. 
#  1.000   1.600   4.350   3.758   5.100   6.900 



# Vérification manuelle des calculs
min_val <- min(iris$Petal.Length)
moyenne <- sum(iris$Petal.Length) / length(iris$Petal.Length)
moyenne
#Résultat : [1] 3.758 

# Calcul des Quartiles via tri 
ordLpetal <- sort(iris$Petal.Length)
# Médiane manuelle 
mediane_manuelle <- (ordLpetal[75] + ordLpetal[76]) / 2 
mediane_manuelle
#Résultat: [1] 4.35

# 1er Quartile (38e valeur)
Q1_manuelle <- ordLpetal[38]
Q1_manuelle
#Résultat : [1] 1.6

#Les calculs sont correctes - YESSSSSS


# 01- Histogramme Petal Length
hist(iris$Petal.Length, col=grey(0.6), main="Histogramme Petal Length")
# Analyse : On voit deux groupes bien séparés. 
# Surement les 'setosa' qui sont plus petites d'un côté.


# 02- Histogram Largeur Pétale 
summary(iris$Petal.Width)
#Résultat:
#   Min. 1st Qu.  Median    Mean 3rd Qu.    Max. 
#  0.100   0.300   1.300   1.199   1.800   2.500 
hist(iris$Petal.Width, main="Hist. Largeur Pétale", col="lightblue")
# Analyse : Comme pour la longueur, il y a deux groupes séparés. 
# Une espèce a des pétales très fins


# 03- Histogram Longueur Sépale
summary(iris$Sepal.Length)
#Résultat
#    Min. 1st Qu.  Median    Mean 3rd Qu.    Max. 
#   4.300   5.100   5.800   5.843   6.400   7.900 
hist(iris$Sepal.Length, main="Hist. Longueur Sépale", col="lightgreen")
# Analyse : Distribution classique, Pas de séparation claire.


# 04- Histogram Largeur Sépale
summary(iris$Sepal.Width)
#Résultat
#   Min. 1st Qu.  Median    Mean 3rd Qu.    Max. 
#   2.000   2.800   3.000   3.057   3.300   4.400 
hist(iris$Sepal.Width, main="Hist. Largeur Sépale", col="orange")
# Analyse : Ça ressemble à une cloche (loi normale), c'est symétrique autour de 3.0.