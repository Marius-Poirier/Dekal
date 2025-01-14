import Foundation
import library  // Importer le module library


func main(){
    var nombreJoueurs : Int=0

    //On demande le nombre de joueur
    while true{
        print("entrez le nombre de joueur (minimum 2):",terminator: "" )
        if let input: String = readLine(), let valeur: Int = Int(input), valeur >= 2 {
            nombreJoueurs = valeur
            break
        } else {
            print("Entrée invalide.")
        }

    }
    

    //On demande le nom des joueurs
    var nomsJoueurs: [String] = Array(repeating: "", count: nombreJoueurs)
    var i: Int = 0
    while i < nombreJoueurs {
        print("Entrez le nom du joueur \(i) : ", terminator: "")
        if let nom: String = readLine(), !nom.isEmpty {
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
    while partie.savoirNombreDeTourRestant() > 0 {
        phase_pioche(partie: &partie)
        phase_dekal(partie: &partie)
        partie.modifierNombreDeTourRestant()
    }
    print("Fin partie")
    for joueur: Joueur in partie.joueurs {
        print("- \(joueur.nom) : \(joueur.score) points")
    }

}

main()





/**
partie = initialiser_partie(nb_joueurs: 2, noms_joueurs: ["Marius","Clement"])


phase_pioche(partie: &partie)

phase_dekal(partie: &partie)
**/


    