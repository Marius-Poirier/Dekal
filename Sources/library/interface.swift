import Foundation


/**On initialise la partie 
   parametres : nb_joueurs: Nombre total de joueurs.
                noms_joueurs: Liste des noms des joueurs
   sortie : une partie avec avec les joueurs de la liste
**/
public func initialiser_partie(nb_joueurs:Int, noms_joueurs:[String]) -> Partie
{
    var joueurs: [Joueur] = []
    //Verification que le nombre de joueur et la taille de la liste des noms est coherent
    assert( noms_joueurs.count == nb_joueurs, "Erreur : le nombre de joueurs et la taille de la liste des noms ne correspondent pas.")
    // Initialise chaque joueur avec son nom correspondant
    for i: Int in 0..<nb_joueurs{
        joueurs.append(Joueur(n: noms_joueurs[i]))
    }

    //On initialise les elements d'une partie 
    var game: Partie = Partie(quiJoue:joueurs[0],joueurs :joueurs)
    var paquet: [Carte] = game.distribuer()
    for j: Int in 0..<nb_joueurs{
        game.joueurs[j].plateau.inititaliser_jeu(paquet: &paquet)
    }
    return game
}


// Gère la phase de pioche 
// Parametre partie: Une instance  de Partie
public func phase_pioche(partie: inout Partie) {
    var j: Int = partie.indice_premier
    var compteur: Int = 0
    while compteur < partie.joueurs.count {
        //Afficher l'etat du jeu
        print(partie.joueurs[j].nom,"\n")
        afficherPioche(piocheJeu: partie.pioche)
        print("\n")
        afficherCartesJoueur(jeuJoueur: partie.joueurs[j].plateau.obtenirJeu())
        var carteValide: Bool = false
        var ligne: Int = -1
        var colonne: Int = -1
        while !carteValide {
            // Obtenir une colonne valide
            var colonneValide: Bool = false
            while !colonneValide {
                print("Entrez le nombre de la colonne (entre 0 et \(partie.joueurs[j].plateau.obtenirJeu().count - 1)): ", terminator: "")
                if let input1: String = readLine(), let valeur: Int = Int(input1), 
                valeur >= 0 && valeur < partie.joueurs[j].plateau.obtenirJeu().count {
                    colonne = valeur
                    colonneValide = true
                } else {
                    print("Entrée invalide. Veuillez entrer un nombre valide pour la colonne.")
                }
            }
            
            // Obtenir une ligne valide
            var ligneValide: Bool = false
            while !ligneValide {
                print("Entrez le nombre de la ligne (entre 0 et \(partie.joueurs[j].plateau.obtenirJeu().count - 1)): ", terminator: "")
                if let input2: String = readLine(), let valeur: Int = Int(input2), 
                valeur >= 0 && valeur < partie.joueurs[j].plateau.obtenirJeu().count {
                    ligne = valeur
                    ligneValide = true
                } else {
                    print("Entrée invalide. Veuillez entrer un nombre valide pour la ligne.")
                }
            }
            if !partie.joueurs[j].plateau.obtenirJeu()[ligne][colonne].EstVisible {
                carteValide = true
            }
            else{
                print("La carte séléctionnée est déjà retournée")
                colonneValide = false
                ligneValide = false 
            }
        }
        // Appeler la méthode de sélection avec des positions valides
        partie.enlever_carte_joueur(position: [ligne,colonne], joueur: j)
        j = (j + 1) % partie.joueurs.count
        compteur += 1
    }
    
}


/// Gère la phase de décalage
/// Parametre partie: Une instance de Partie 
public func phase_dekal(partie: inout Partie) {
    //Afficher l'etat du jeu
    var j: Int = partie.indice_premier
    var compteur: Int = 0
    while compteur < partie.joueurs.count {
        print("pioche: ","\n")
        afficherPioche(piocheJeu: partie.pioche)
        print("\n")
        print(partie.joueurs[j].nom," :\n")
        afficherCartesJoueur(jeuJoueur: partie.joueurs[j].plateau.obtenirJeu())
        // Obtenir un indice valide
        var indice: Int = -1
        var indiceValide: Bool = false
        while !indiceValide {
            print("Entrez l'indice de la carte a prendre dans la pioche (entre 0 et \(partie.joueurs.count - 1)): ", terminator: "")
            if let input1: String = readLine(), let valeur: Int = Int(input1), 
               valeur >= 0 && valeur < partie.joueurs[j].plateau.obtenirJeu().count {//condition pour que l'indice de la carte soit valide
                indice = valeur
                indiceValide = true
            } else {
                print("Entrée invalide. Veuillez entrer un nombre valide pour l'indice de la carte.")
            }
        }
        var carte: Carte = partie.pioche.enlever_carte_pioche(position: indice)

        // Obtenir une direction valide
        var direction: Directions = Directions.gauche
        var directionValide: Bool = false
        let liste_directions_possibles: [Directions] = partie.joueurs[j].plateau.deplacements_possibles
        while !directionValide {
            print("Entrez la direction de la carte a insérer dans le jeu (parmis les cas suivants: haut,bas,gauche,droite): ", terminator: "")
            if let valeur: String = readLine(), //Condition pour une direction valide
                ((valeur == "haut" && liste_directions_possibles.contains(Directions.haut)) || (valeur == "bas" && liste_directions_possibles.contains(Directions.bas)) || (valeur == "droite"  && liste_directions_possibles.contains(Directions.droite)) || (valeur == "gauche" && liste_directions_possibles.contains(Directions.gauche))) {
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
                print("Entrée invalide. Veuillez entrer une direction valide pour la direction de la carte.")
            }
        }
        //Insertion de la carte dans le jeu et affichage 
        partie.joueurs[j].plateau.pousser_carte(direction: direction,carte: &carte)
        afficherCartesJoueur(jeuJoueur: partie.joueurs[j].plateau.obtenirJeu())
        j = (j + 1) % partie.joueurs.count
        compteur += 1
    }
    partie.indice_premier = (partie.indice_premier + 1) % partie.joueurs.count
    partie.quiJoue = partie.joueurs[partie.indice_premier]
}


// Determine le premier joueur 
public func PremierTour(partie: inout Partie){
    var indice_joueur_premier:Int = 0
    var joueurPremier: Joueur = partie.joueurs[0]
    var cartePlusFaible: Int = 11 

    for j: Int in 0..<partie.joueurs.count {
        print(partie.joueurs[j].nom,"\n")
        afficherPioche(piocheJeu: partie.pioche)
        print("\n")
        afficherCartesJoueur(jeuJoueur: partie.joueurs[j].plateau.obtenirJeu())
        var colonne: Int = -1
        var ligne: Int = -1

        // Obtenir une colonne valide
        while colonne < 0 || colonne >= partie.joueurs[j].plateau.obtenirJeu().count {
            print("Entrez le numéro de la colonne : ", terminator: "")
            if let input1: String = readLine(), let valeur: Int = Int(input1), 
                valeur >= 0 && valeur < partie.joueurs[j].plateau.obtenirJeu().count {                
                    colonne = valeur
            } else {
                print("Entrée invalide. Veuillez entrer un nombre valide pour la colonne. ")
            }
            
        }

        // Obtenir une ligne valide
        while ligne < 0 || ligne >= partie.joueurs[j].plateau.obtenirJeu()[0].count {
            print("Entrez le numéro de la ligne : ", terminator: "")
            if let input2: String = readLine(), let valeur: Int = Int(input2), valeur >= 0 && valeur < partie.joueurs[j].plateau.obtenirJeu()[colonne].count {
                ligne = valeur
            } else {
                print("Entrée invalide. Veuillez entrer un nombre valide pour la ligne.")
            }
        }

        // Calcul de la carte la plus faible
        let carte: Carte = partie.joueurs[j].plateau.obtenirJeu()[ligne][colonne]
        if carte.valeur < cartePlusFaible {
            cartePlusFaible = carte.valeur
            joueurPremier = partie.joueurs[j]
            indice_joueur_premier = j
        }
        partie.enlever_carte_joueur(position:[ligne,colonne], joueur:j)
    }
    partie.quiJoue = joueurPremier
    partie.indice_premier = indice_joueur_premier
}
public var simulatedInputs: [String] = [] 

public func mockReadLine() -> String? {
    return simulatedInputs.isEmpty ? nil : simulatedInputs.removeFirst()
}

/**On initialise la partie 
   parametres : nb_joueurs: Nombre total de joueurs.
                noms_joueurs: Liste des noms des joueurs
   sortie : une partie avec avec les joueurs de la liste
**/
public func demo_initialiser_partie(nb_joueurs:Int, noms_joueurs:[String]) -> Partie
{
    var joueurs: [Joueur] = []
    //Verification que le nombre de joueur et la taille de la liste des noms est coherent
    assert( noms_joueurs.count == nb_joueurs, "Erreur : le nombre de joueurs et la taille de la liste des noms ne correspondent pas.")
    // Initialise chaque joueur avec son nom correspondant
    for i: Int in 0..<nb_joueurs{
        joueurs.append(Joueur(n: noms_joueurs[i]))
    }

    //On initialise les elements d'une partie 
    var game: Partie = Partie(quiJoue:joueurs[0],joueurs :joueurs)
    var paquet: [Carte] = game.distribuer()
    for j: Int in 0..<nb_joueurs{
        game.joueurs[j].plateau.inititaliser_jeu(paquet: &paquet)
    }
    return game
}


// Gère la phase de pioche 
// Parametre partie: Une instance  de Partie
public func demo_phase_pioche(partie: inout Partie) {
    var j: Int = partie.indice_premier
    var compteur: Int = 0
    while compteur < partie.joueurs.count {
        print("\nphase pioche :\n")
        //Afficher l'etat du jeu
        print("\n",partie.joueurs[j].nom,"\n")
        afficherPioche(piocheJeu: partie.pioche)
        print("\n")
        afficherCartesJoueur(jeuJoueur: partie.joueurs[j].plateau.obtenirJeu())
        print("\n")
        var carteValide: Bool = false
        var ligne: Int = -1
        var colonne: Int = -1
        while !carteValide {
            // Obtenir une colonne valide
            var colonneValide: Bool = false
            while !colonneValide {
                if let input1: String = mockReadLine(), let valeur: Int = Int(input1), 
                valeur >= 0 && valeur < partie.joueurs[j].plateau.obtenirJeu().count {
                    colonne = valeur
                    colonneValide = true
                } else {
                    print("Entrée invalide. Veuillez entrer un nombre valide pour la colonne.")
                }
            }
            
            // Obtenir une ligne valide
            var ligneValide: Bool = false
            while !ligneValide {
                if let input2: String = mockReadLine(), let valeur: Int = Int(input2), 
                valeur >= 0 && valeur < partie.joueurs[j].plateau.obtenirJeu().count {
                    ligne = valeur
                    ligneValide = true
                } else {
                    print("Entrée invalide. Veuillez entrer un nombre valide pour la ligne.")
                }
            }
            if !partie.joueurs[j].plateau.obtenirJeu()[ligne][colonne].EstVisible {
                carteValide = true
            }
            else{
                print("La carte séléctionnée est déjà retournée")
                colonneValide = false
                ligneValide = false 
            }
        }
        // Appeler la méthode de sélection avec des positions valides
        partie.enlever_carte_joueur(position: [ligne,colonne], joueur: j)
        j = (j + 1) % partie.joueurs.count
        compteur += 1
    }
    
}


/// Gère la phase de décalage
/// Parametre partie: Une instance de Partie 
public func demo_phase_dekal(partie: inout Partie) {
    //Afficher l'etat du jeu
    var j: Int = partie.indice_premier
    var compteur: Int = 0
    while compteur < partie.joueurs.count {
        print("\nphase decale :\n")
        print("\n",partie.joueurs[j].nom,"\n")
        print("pioche: ","\n")
        afficherPioche(piocheJeu: partie.pioche)
        print("\n")
        print("jeu avant decale :\n")
        afficherCartesJoueur(jeuJoueur: partie.joueurs[j].plateau.obtenirJeu())
        print("\n")
        // Obtenir un indice valide
        var indice: Int = -1
        var indiceValide: Bool = false
        while !indiceValide {
            if let input1: String = mockReadLine(), let valeur: Int = Int(input1), 
               valeur >= 0 && valeur < partie.joueurs[j].plateau.obtenirJeu().count {//condition pour que l'indice de la carte soit valide
                indice = valeur
                indiceValide = true
            } else {
                print("Entrée invalide. Veuillez entrer un nombre valide pour l'indice de la carte.")
            }
        }
        var carte: Carte = partie.pioche.enlever_carte_pioche(position: indice)

        // Obtenir une direction valide
        var direction: Directions = Directions.gauche
        var directionValide: Bool = false
        let liste_directions_possibles: [Directions] = partie.joueurs[j].plateau.deplacements_possibles
        while !directionValide {
            if let valeur: String = mockReadLine(), //Condition pour une direction valide
                ((valeur == "haut" && liste_directions_possibles.contains(Directions.haut)) || (valeur == "bas" && liste_directions_possibles.contains(Directions.bas)) || (valeur == "droite"  && liste_directions_possibles.contains(Directions.droite)) || (valeur == "gauche" && liste_directions_possibles.contains(Directions.gauche))) {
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
                print("Entrée invalide. Veuillez entrer une direction valide pour la direction de la carte.")
            }
        }
        //Insertion de la carte dans le jeu et affichage 
        partie.joueurs[j].plateau.pousser_carte(direction: direction,carte: &carte)
        print("jeu après decale :\n")
        afficherCartesJoueur(jeuJoueur: partie.joueurs[j].plateau.obtenirJeu())
        print("\n")

        j = (j + 1) % partie.joueurs.count
        compteur += 1
    }
    partie.indice_premier = (partie.indice_premier + 1) % partie.joueurs.count
    partie.quiJoue = partie.joueurs[partie.indice_premier]
}


// Determine le premier joueur 
public func demo_PremierTour(partie: inout Partie){
    var indice_joueur_premier:Int = 0
    var joueurPremier: Joueur = partie.joueurs[0]
    var cartePlusFaible: Int = 11 

    for j: Int in 0..<partie.joueurs.count {
        print("\n")
        print(partie.joueurs[j].nom,"\n")
        afficherPioche(piocheJeu: partie.pioche)
        print("\n")
        afficherCartesJoueur(jeuJoueur: partie.joueurs[j].plateau.obtenirJeu())
        print("\n")
        var colonne: Int = -1
        var ligne: Int = -1

        // Obtenir une colonne valide
        
        while colonne < 0 || colonne >= partie.joueurs[j].plateau.obtenirJeu().count {
            if let input1: String = mockReadLine() {
                if let valeur: Int = Int(input1), valeur >= 0 && valeur < partie.joueurs[j].plateau.obtenirJeu().count {
                    colonne = valeur
                } else {
                    print("Entrée invalide. Veuillez entrer un nombre valide pour la colonne. DEMO")
                }
            }
        }

        // Obtenir une ligne valide
        while ligne < 0 || ligne >= partie.joueurs[j].plateau.obtenirJeu()[0].count {
            if let input2: String = mockReadLine(), let valeur: Int = Int(input2), valeur >= 0 && valeur < partie.joueurs[j].plateau.obtenirJeu()[colonne].count {
                ligne = valeur

            } else {
                print("Entrée invalide. Veuillez entrer un nombre valide pour la ligne.")
            }
        }

        // Calcul de la carte la plus faible
        let carte: Carte = partie.joueurs[j].plateau.obtenirJeu()[ligne][colonne]
        if carte.valeur < cartePlusFaible {
            cartePlusFaible = carte.valeur
            joueurPremier = partie.joueurs[j]
            indice_joueur_premier = j
        }
        partie.enlever_carte_joueur(position:[ligne,colonne], joueur:j)
    }
    partie.quiJoue = joueurPremier
    partie.indice_premier = indice_joueur_premier
}       