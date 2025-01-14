public struct Plateau: PPlateau,CustomStringConvertible{
    public var jeu : [[Carte]] = Array(repeating: Array(repeating: Carte(v: -1), count: 3), count: 3)
    public var position_carte_vide: [Int] = [-1,-1] //tableau de 2 termes le premier est la ligne, le deuxieme la collonne 
    
    public var description: String {
        var retour : String = ""
        for elt: [Carte] in jeu{
            retour += "\(elt)\n"
        }
        return "\(retour)"
    }

    // Calcul des directions possibles en fonction de la position de la carte vide
    var deplacements_possibles: [Directions]{
        let lignes: Int = jeu.count
        let colonnes: Int = jeu[0].count
        var directions: [Directions] = [Directions.haut, Directions.bas, Directions.droite, Directions.gauche]
        var complet: Bool = true 
        
        if position_carte_vide[1] >= colonnes - 1 {
            directions.remove(at: 2)
            complet = false
        }

        if position_carte_vide[1] <= 0 {
            directions.remove(at: 3)
            complet = false
        }

        if position_carte_vide[0] >= lignes - 1 {
            directions.remove(at: 1)
            complet = false
        }

        if position_carte_vide[0] <= 0 {
            directions.remove(at: 0)
            complet = false
        }

        if complet {
            directions = [Directions.haut, Directions.bas, Directions.droite, Directions.gauche]
        }
        return directions
    }

    mutating func pousser_carte(direction: Directions, carte: inout Carte) {
        carte.EstVisible = true
        let lignes = jeu.count
        let colonnes = jeu[0].count

        guard position_carte_vide[0] >= 0, position_carte_vide[0] < lignes,
            position_carte_vide[1] >= 0, position_carte_vide[1] < colonnes else {
            print("Erreur : position_carte_vide hors limites.")
            return
        }

        switch direction {
        case .droite:
            for col in stride(from: position_carte_vide[1], to: colonnes - 1, by: 1) {
                jeu[position_carte_vide[0]][col] = jeu[position_carte_vide[0]][col + 1]
            }
            jeu[position_carte_vide[0]][colonnes - 1] = carte
            position_carte_vide[1] += 1

        case .gauche:
            for col in stride(from: position_carte_vide[1], to: 0, by: -1) {
                jeu[position_carte_vide[0]][col] = jeu[position_carte_vide[0]][col - 1]
            }
            jeu[position_carte_vide[0]][0] = carte
            position_carte_vide[1] -= 1

        case .bas:
            for collone in stride(from: position_carte_vide[0], to: lignes - 1, by: 1) {
                jeu[collone][position_carte_vide[1]] = jeu[collone + 1][position_carte_vide[1]]
            }
            jeu[lignes - 1][position_carte_vide[1]] = carte
            position_carte_vide[0] += 1

        case .haut:
            for collone in stride(from: position_carte_vide[0], to: 0, by: -1) {
                jeu[collone][position_carte_vide[1]] = jeu[collone - 1][position_carte_vide[1]]
            }
            jeu[0][position_carte_vide[1]] = carte
            position_carte_vide[0] -= 1
        }
    }



    //axe sert a savoir si c'est une ligne ou une collone
    // 0 = ligne, 1 = colonne
    public func possible_bouger_ligne(ligne: Int, axe: Int) -> Bool {
        if axe == 0 && ligne == position_carte_vide[0]{
            return true
        }
        if axe == 1 && ligne == position_carte_vide[1]{
            return true
        } 
        else{
            return false
        }
    }
    public mutating func enlever_carte(position:[Int]){
        position_carte_vide = position
        jeu[position[0]][position[1]] = Carte(v: -2)    
    }

    public func calcul_score() -> Int{
        var score: Int = 0
        for i: Int in 0...(jeu.count-1){
            for j: Int in 0...(jeu[i].count-1){
                if annule_valeur(position: [i, j]) == false{
                    score += jeu[i][j].valeur
                }
            }
        }
        return score
    }
    public func annule_valeur(position: [Int]) -> Bool {
        let ligne = position[0]
        let colonne = position[1]

        // Vérifie que la position est valide
        guard ligne >= 0, ligne < jeu.count, colonne >= 0, colonne < jeu[0].count else {
            return false
        }

        // Vérifie les cartes adjacentes en respectant les limites
        if ligne + 1 < jeu.count {
            if jeu[ligne + 1][colonne].valeur == jeu[ligne][colonne].valeur {
                return true
            }
        }
        if ligne - 1 >= 0 {
            if jeu[ligne - 1][colonne].valeur == jeu[ligne][colonne].valeur {
                return true
            }
        }
        if colonne + 1 < jeu[ligne].count {
            if jeu[ligne][colonne + 1].valeur == jeu[ligne][colonne].valeur {
                return true
            }
        }
        if colonne - 1 >= 0 {
            if jeu[ligne][colonne - 1].valeur == jeu[ligne][colonne].valeur {
                return true
            }
        }

        return false
    }


    public mutating func inititaliser_jeu(paquet: inout [Carte]){
        for j: Int in 0...2{
            for i: Int in 0...2{
                jeu[j][i] = paquet[0]
                paquet.removeFirst() 
            }
        }
    }
}

