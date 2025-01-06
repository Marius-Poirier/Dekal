import Foundation
import library  // Importer le module library

func initialiser_partie(nb_joueurs:Int, noms_joueurs:[String]) -> Partie
{
    var joueurs: [Joueur] = []
    assert( noms_joueurs.count == nb_joueurs, "Erreur : le nombre de joueurs et la taille de la liste des noms ne correspondent pas.")
    for i: Int in 0..<nb_joueurs{
        joueurs.append(Joueur(n: noms_joueurs[i]))
    }
    var game: Partie = Partie(quiJoue:joueurs[0],joueurs :joueurs)
    var paquet: [Carte] = game.distribuer()
    for j: Int in 0..<nb_joueurs{
        game.joueurs[j].plateau.inititaliser_jeu(paquet: &paquet)
    }
    return game
}

var partie: Partie


partie = initialiser_partie(nb_joueurs: 1, noms_joueurs: ["Marius"])

// print(joueurs)
// print("##################################################################################################")
// print(paquet)
// print("##################################################################################################")
// print(partie)
// print("##################################################################################################")
// print(joueurs[0].plateau)
print(partie.joueurs[0].plateau.pioche)

func tour_pioche(partie: inout Partie) {
    for j: Int in 0..<partie.joueurs.count {
        print(partie.joueurs[j].nom,"\n",partie.joueurs[j].plateau)
        
        // Obtenir une colonne valide
        var colonne: Int = -1
        var colonneValide: Bool = false
        while !colonneValide {
            print("Entrez le nombre de la colonne (entre 0 et \(partie.joueurs[j].plateau.jeu.count - 1)): ", terminator: "")
            if let input1: String = readLine(), let valeur: Int = Int(input1), 
               valeur >= 0 && valeur < partie.joueurs[j].plateau.jeu.count {
                colonne = valeur
                colonneValide = true
            } else {
                print("Entrée invalide. Veuillez entrer un nombre valide pour la colonne.")
            }
        }
        
        // Obtenir une ligne valide
        var ligne: Int = -1
        var ligneValide: Bool = false
        while !ligneValide {
            print("Entrez le nombre de la ligne (entre 0 et \(partie.joueurs[j].plateau.jeu.count - 1)): ", terminator: "")
            if let input2: String = readLine(), let valeur: Int = Int(input2), 
               valeur >= 0 && valeur < partie.joueurs[j].plateau.jeu.count {
                ligne = valeur
                ligneValide = true
            } else {
                print("Entrée invalide. Veuillez entrer un nombre valide pour la ligne.")
            }
        }
        
        // Appeler la méthode de sélection avec des positions valides
        partie.joueurs[j].selectionner_carte_jeu(position: [ligne, colonne])
        partie.modifierPhaseDeJeu()
    }
}


tour_pioche(partie: &partie)
print(partie)
print(partie.joueurs)
print(partie.joueurs[0].plateau.pioche)
