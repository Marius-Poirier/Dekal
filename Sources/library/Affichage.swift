

//On affiche les cartes du tableau
public func afficherCartesJoueur(jeuJoueur: [[Carte]]) {
    for i in 0..<jeuJoueur.count {
        for j in 0..<jeuJoueur[i].count{
            if jeuJoueur[i][j].EstVisible {
                print("\(jeuJoueur[i][j].valeur)", terminator: "\t")
            } else {
                print("/", terminator: "\t")
            }
        }
        print()
    }
}

//On affiche la pioche
public func afficherPioche(piocheJeu: Pioche) {
    for carte in piocheJeu.pioche {
        if let carte = carte { // Déballage optionnel
            print("\(carte.valeur)", terminator: "\t")
        } else {
            print("/", terminator: "\t")
        }
    }
}


//On demande au joueur d'ajouter une carte a la pioche
public func JoueurAjouteCartePioche(jeuJoueur: inout Plateau, piocheJeu: inout Pioche) {
    print("indiquez les coordonnees de la carte que vous voulez ajouter a la pioche : 'ligne,colonne' (la premiere ligne/colonne vaut 0 la seconde 1...)")
    guard let input = readLine() else {
        print("Erreur de lecture de l'entrée.")
        return
    }

    // On transforme la chaîne de caractères en un tableau d'entiers
    let components = input.split(separator: ",").map { String($0).trimmingCharacters(in: .whitespaces) }

    // On vérifie que le tableau a bien deux éléments
    guard components.count == 2,
          let ligne = Int(components[0]), ligne >= 0,
          let colonne = Int(components[1]), colonne >= 0,
          ligne < jeuJoueur.jeu.count,
          colonne < jeuJoueur.jeu[ligne].count else {
        print("Coo incorrecte. Assurez-vous d'utiliser 'ligne, colonne'")
        return
    }

    // Ajoute la carte à la pioche et remet une carte 
    let carteTemp = jeuJoueur.jeu[ligne][colonne] 
    piocheJeu.ajouter_carte_pioche(carte:carteTemp)
    jeuJoueur.jeu[ligne][colonne] = Carte(v:-1) 
}

public func JoueurDecaleCarte(jeuJoueur: inout Plateau, piocheJeu: inout Pioche) {
    print("Donnez la valeur de la carte que vous voulez prendre de la pioche :")
    guard let inputValCarte = readLine(), let valeurCarte = Int(inputValCarte) else {
        print("Erreur de lecture de l'entrée.")
        return
    }

    print("Indiquer dans quelle direction voulez-vous ajouter cette carte : haut, bas, droite, gauche")
    guard let inputDirection = readLine()?.lowercased(), let direction = Directions(rawValue: inputDirection) else {
        print("Erreur de lecture de l'entrée ou direction invalide.")
        return
    }

    // Cherche la carte dans la pioche
    var carteAMettre: Carte?
    for carte in piocheJeu.pioche {
        if let carte = carte, carte.valeur == valeurCarte {
            carteAMettre = carte
            break
        }
    }

    // Vérifie si la carte a été trouvée
    guard let carte = carteAMettre else {
        print("La carte avec la valeur \(valeurCarte) n'a pas été trouvée dans la pioche.")
        return
    }

    // Pousse la carte sur le plateau
    jeuJoueur.enlever_carte(position: jeuJoueur.position_carte_vide)
    jeuJoueur.pousser_carte(direction: direction, carte: carte)
}
