import Foundation
import library  

func main(){
    let nombreJoueurs : Int=2
    var nomsJoueurs: [String] = Array(repeating: "", count: nombreJoueurs)
    var i: Int = 0

    //On demande le nom des joueurs 
    while i < nombreJoueurs {
        print("Entrez le nom du joueur \(i) : ", terminator: "")
        if let nom: String = readLine(), !nom.isEmpty { //On verifie que l'entree est une chaine de charactere non null
            nomsJoueurs[i] = nom
            i += 1
        } else {
            print("Nom invalide. Veuillez entrer un nom non valide.")
            i -= 1 // Redemander le nom pour ce joueur
        }
    }
    print(nomsJoueurs)

    //initialisation partie
    var partie: Partie
    partie = initialiser_partie(nb_joueurs: nombreJoueurs, noms_joueurs: nomsJoueurs)

    //On commence le jeu 
    PremierTour(partie: &partie)
    phase_dekal(partie: &partie)
    partie.modifierNombreDeTourRestant()
    while partie.savoirNombreDeTourRestant() > 0 {
        phase_pioche(partie: &partie)
        phase_dekal(partie: &partie)
        partie.modifierNombreDeTourRestant()
    }
    print("Fin partie")
    for joueur: Joueur in partie.joueurs {
        print("- \(joueur.nom) : \(joueur.plateau.calcul_score()) points")
    }

}

main()