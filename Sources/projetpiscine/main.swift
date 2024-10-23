import Foundation
import library  // Importer le module library

let j1: Joueur = Joueur()
let j2: Joueur = Joueur()
let test: Partie = Partie(quiJoue:j1,joueurs :[j1,j2])
let paquet: [Carte] = test.distribuer()
print(paquet)
