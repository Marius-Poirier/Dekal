//On affiche les cartes du tableau
public func afficherCartesJoueur(jeuJoueur: [[Carte]]) {
    for i: Int in 0..<jeuJoueur.count {
        for j: Int in 0..<jeuJoueur[i].count{
            if jeuJoueur[i][j].EstVisible {//On verifie que la carte est face visible pour l'afficher 
                print("\(jeuJoueur[i][j].valeur)", terminator: "\t")//Si face visible
            } 
            else if jeuJoueur[i][j].valeur == -2{
                print("X", terminator: "\t")
            }
            else {
                print("/", terminator: "\t")// Si face caché 
            }
        }
        print()
    }
}

//On affiche la pioche
public func afficherPioche(piocheJeu: Pioche) {
    for carte: Carte in piocheJeu.obtenirPioche() {
        print("\(carte.valeur)", terminator: "\t")
    }
}