import Foundation
import library  // Importer le module library

var partie: Partie

partie = initialiser_partie(nb_joueurs: 2, noms_joueurs: ["Marius","Clement"])

phase_pioche(partie: &partie)

phase_dekal(partie: &partie)