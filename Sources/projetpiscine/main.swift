import Foundation
import library  // Importer le module library

var partie: Partie


func main(){
    var nombreJoueur : Int=0

    //On demande le nombre de joueur
    while true{
        print("entrez le nombre de joueur (minimum 2):",terminator "" )
        if let input = readLine(), let valeur = Int(input), valeur >= 2 {
            nombreJoueurs = valeur
            break
        } else {
            print("Entrée invalide.")
        }

    }

    //On demande le nom des joueurs
    var nomsJoueurs: [String] = Array(repeating: "", count: nombreJoueurs)
    for i in 0...<nombreJoueurs {
        print("Entrez le nom du joueur \(i) : ", terminator: "")
        if let nom = readLine(), !nom.isEmpty {
            nomsJoueurs.append(nom)
        } else {
            print("Nom invalide. Veuillez entrer un nom non valide.")
            i -= 1 // Redemander le nom pour ce joueur
        }
    }

    //initialisation partie
    partie = initialiser_partie(nb_joueurs: nombreJoueurs, noms_joueurs: nomsJoueurs)

    //On commence le jeu 
    while partie.savoirNombreDeTourRestant() > 0 {
        phase_pioche(partie: &partie)
        phase_dekal(partie: &partie)
        partie.modifierNombreDeTourRestant()
    }
    print("Fin partie")
    for joueur in partie.joueurs {
        print("- \(joueur.nom) : \(joueur.score) points")
    }

}

main()





/**
partie = initialiser_partie(nb_joueurs: 2, noms_joueurs: ["Marius","Clement"])


phase_pioche(partie: &partie)

phase_dekal(partie: &partie)
**/


    