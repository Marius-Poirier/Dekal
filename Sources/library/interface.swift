import Foundation

public func initialiser_partie(nb_joueurs:Int, noms_joueurs:[String]) -> Partie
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

public func phase_pioche(partie: inout Partie) {
    for j: Int in 0..<partie.joueurs.count {
        print(partie.joueurs[j].nom,"\n")
        afficherPioche(piocheJeu: partie.pioche)
        print("\n")
        afficherCartesJoueur(joueur: partie.joueurs[j])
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
        partie.enlever_carte_joueur(position:[ligne,colonne], joueur:j)
        partie.modifierPhaseDeJeu()
    }
}

public func phase_dekal(partie: inout Partie) {
    for j: Int in 0..<partie.joueurs.count {
        print("pioche: ","\n")
        afficherPioche(piocheJeu: partie.pioche)
        print("\n")
        print(partie.joueurs[j].nom," :\n")
        afficherCartesJoueur(joueur: partie.joueurs[j])
        // Obtenir un indice valide
        var indice: Int = -1
        var indiceValide: Bool = false
        while !indiceValide {
            print("Entrez l'indice de la carte a prendre dans la pioche (entre 0 et \(partie.joueurs.count - 1)): ", terminator: "")
            if let input1: String = readLine(), let valeur: Int = Int(input1), 
               valeur >= 0 && valeur < partie.joueurs[j].plateau.jeu.count {
                indice = valeur
                indiceValide = true
            } else {
                print("Entrée invalide. Veuillez entrer un nombre valide pour l'indice de la carte.")
            }
        }
        let carte: Carte = partie.pioche.enlever_carte_pioche(position: indice)

        // Obtenir une direction valide
        var direction: Directions = Directions.gauche
        var directionValide: Bool = false
        while !directionValide {
            print("Entrez la direction de la carte a insérer dans le jeu (parmis les cas suivants: haut,bas,gauche,droite): ", terminator: "")
            if let valeur: String = readLine(), 
                (valeur == "haut" || valeur == "bas" || valeur == "droite" || valeur == "gauche") {
                if valeur == "haut"{
                    direction = Directions.haut
                }
                if valeur == "bas"{
                    direction = Directions.bas
                }
                if valeur == "droite"{
                    direction = Directions.droite
                }
                if valeur == "gauche"{
                    direction = Directions.gauche
                }
                directionValide = true 
            } else {
                print("Entrée invalide. Veuillez entrer un nombre valide pour l'indice de la carte.")
            }
        }
        partie.joueurs[j].plateau.pousser_carte(direction: direction,carte: carte)
        afficherCartesJoueur(joueur: partie.joueur[j])
    }
}

public func afficherCartesJoueur(joueur : Joueur) {
    let jeuJoueur = joueur.plateau.jeu
    for i in 0..<jeuJoueur.count {
        for j in 0..<jeuJoueur[i].count{
            if jeuJoueur[i][j].estVisible {
                print("\(jeuJoueur[i][j].valeur)", terminator: "\t")
            } else {
                print("/", terminator: "\t")
            }
        }
        print()
    }
}

public func afficherPioche(piocheJeu: Pioche) {
    for carte in piocheJeu.pioche {
        if carte.valeur==-1 { 
            print(".", terminator: "\t")
        } else {
            print("\(carte.valeur)", terminator: "\t")
        }
    }
}