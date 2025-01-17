import Foundation
import library  


func demoMain() {
    var nombreJoueurs: Int = 0

    // Demande du nombre de joueurs
    while true {
        print("Entrez le nombre de joueurs (minimum 2, maximum 4):", terminator: " ")
        if let input: String = mockReadLine(), let valeur: Int = Int(input), valeur >= 2 && valeur <= 4 {
            nombreJoueurs = valeur
            break
        } else {
            print("Entrée invalide.")
        }
        Thread.sleep(forTimeInterval: 1.0)

    }

    var nomsJoueurs: [String] = Array(repeating: "", count: nombreJoueurs)
    var i: Int = 0

    // Demande des noms des joueurs
    while i < nombreJoueurs {
        print("Entrez le nom du joueur \(i + 1): ", terminator: "")
        if let nom: String = mockReadLine(), !nom.isEmpty {
            nomsJoueurs[i] = nom
            i += 1
        } else {
            print("Nom invalide. Veuillez entrer un nom non vide.")
        }
        Thread.sleep(forTimeInterval: 1.0)

    }
    print("Noms des joueurs :", nomsJoueurs)

    // Initialisation de la partie
    var partie: Partie = demo_initialiser_partie(nb_joueurs: nombreJoueurs, noms_joueurs: nomsJoueurs)

    // Déroulement de la partie
    demo_PremierTour(partie: &partie)
    demo_phase_dekal(partie: &partie)
    print("\n\(partie.savoirNombreDeTourRestant())", "TOUR RESTANT \n")

    partie.modifierNombreDeTourRestant()
    while partie.savoirNombreDeTourRestant() > 0 {
        print("\n\(partie.savoirNombreDeTourRestant())", "TOUR RESTANT \n")
        demo_phase_pioche(partie: &partie)
        demo_phase_dekal(partie: &partie)
        partie.modifierNombreDeTourRestant()
        Thread.sleep(forTimeInterval: 1.0)
        

    }
    print("Fin de la partie")
    for joueur in partie.joueurs {
        print("- \(joueur.nom) : \(joueur.plateau.calcul_score()) points")
    }
}

func demo() {
    // Remplir les entrées simulées pour le jeu
    simulatedInputs = [
    "3",         // Nombre de joueurs
    "J1",        // Nom joueur 1
    "J2",        // Nom joueur 2
    "J3",        // Nom joueur 3

    // Tour 1
    "0", "0", "0", "0", "0", "0", "0", "droite", "1", "droite", "2", "droite",

    // Tour 2
    "0", "1", "0", "1", "0", "1", "0", "droite", "1", "droite", "2", "droite",

    // Tour 3
    "0", "2", "0", "2", "0", "2", "0", "droite", "1", "droite", "2", "droite",

    // Tour 4
    "0", "3", "0", "3", "0", "3", "0", "droite", "1", "droite", "2", "droite",

    // Tour 5
    "0", "0", "0", "0", "0", "0", "0", "bas", "1", "bas", "2", "bas",

    // Tour 6
    "2", "0", "2", "0", "2", "0", "0", "bas", "1", "bas", "2", "bas",

    // Tour 7
    "1", "0", "1", "0", "1", "0", "0", "bas", "1", "bas", "2", "bas",

    // Tour 8
    "2", "0", "2", "0", "2", "0", "0", "gauche", "1", "gauche", "2", "gauche",

    // Tour 9
    "2", "1", "2", "1", "2", "1", "0", "gauche", "1", "gauche", "2", "gauche",

    // Tour 10
    "2", "2", "2", "2", "2", "2", "0", "gauche", "1", "gauche", "2", "gauche",

    // Tour 11
    "2", "2", "2", "2", "2", "2", "0", "haut", "1", "haut", "2", "haut",

    // Tour 12
    "1","2", "1", "2", "1", "2", "0", "haut", "1", "haut", "2", "haut",

    // Tour 13
    "2", "2", "2", "2", "2", "2", "0", "bas", "1", "bas", "2", "bas",

    // Tour 14
    "1", "2", "1", "2", "1", "2", "0", "haut", "1", "haut", "2", "haut",

    // Tour 15
    "2", "1", "2", "1", "2", "1", "0", "droite", "1", "droite", "2", "droite",

    // Tour 16
    "1", "2", "1", "2", "1", "2", "0", "gauche", "1", "gauche", "2", "gauche"
]


    print("Démarrage de la démo avec \(simulatedInputs[0]) joueurs...")
    demoMain()
}

func main(){
    var nombreJoueurs : Int=0

    //On demande le nombre de joueur
    while true{
        print("entrez le nombre de joueur (minimum 2, maximum 4):",terminator: "" )
        if let input: String = readLine(), let valeur: Int = Int(input), valeur >= 2 && valeur <= 4{//On verifie que l'entrée
        //ecrite est bien un entier >=2 non nil
            nombreJoueurs = valeur
            break
        } else {
            print("Entrée invalide.")
        }

    }
    
    
    var nomsJoueurs: [String] = Array(repeating: "", count: nombreJoueurs)
    var i: Int = 0

    //On demande le nom des joueurs 
    while i < nombreJoueurs {
        print("Entrez le nom du joueur \(i) : ", terminator: "")
        if let nom: String = readLine(), !nom.isEmpty { //On verifie que l'entree est une chaine de charactere non null
            nomsJoueurs[i] = nom
            i += 1
        } else {
            print("Nom invalide. Veuillez entrer un nom valide.")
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

func mode(){
    print("Entrez le mode: (demo,jeu): ", terminator: "")
        if let mode: String = readLine(), !mode.isEmpty { //On verifie que l'entree est une chaine de charactere non null
            if mode == "demo"{
                demo()
            }
            else if mode == "jeu"{
                main()
            }
        } else {
            print("mode invalide. Veuillez entrer un mode valide.")
        }
}

mode()