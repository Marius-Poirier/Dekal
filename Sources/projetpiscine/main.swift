import Foundation
import library  // Importer le module library

var partie: Partie

partie = initialiser_partie(nb_joueurs: 2, noms_joueurs: ["Marius","Clement"])

print(partie.pioche)

tour_pioche(partie: &partie)
print(partie)
print(partie.joueurs)
print(partie.pioche)
