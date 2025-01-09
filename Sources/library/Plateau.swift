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
    mutating func pousser_carte(direction: Directions, carte: Carte) {
        if direction == Directions.droite{ //quand on pousse la carte VERS la droite
            var pos: Int = position_carte_vide[1] //nouvelle variable qui traque la position de la carte vide au court des déplacements
            var stock: Carte
            while pos != (jeu.count-1){
                stock = jeu[position_carte_vide[0]][pos]
                jeu[position_carte_vide[0]][pos] = jeu[position_carte_vide[0]][pos+1]
                jeu[position_carte_vide[0]][pos+1] = stock
                pos += 1
            }
            jeu[position_carte_vide[0]][pos] = carte
        }
        if direction == Directions.gauche{ //quand on pousse la carte VERS la gauche
            var pos: Int = position_carte_vide[1] //nouvelle variable qui traque la position de la carte vide au court des déplacements
            var stock: Carte
            while pos != 0{
                stock = jeu[position_carte_vide[0]][pos]
                jeu[position_carte_vide[0]][pos] = jeu[position_carte_vide[0]][pos-1]
                jeu[position_carte_vide[0]][pos-1] = stock
                pos -= 1
            }
            jeu[position_carte_vide[0]][pos] = carte
        }
        if direction == Directions.bas{ //quand on pousse la carte VERS le bas
            var pos: Int = position_carte_vide[0] //nouvelle variable qui traque la position de la carte vide au court des déplacements
            var stock: Carte
            while pos != 0{
                stock = jeu[pos][position_carte_vide[1]]
                jeu[pos][position_carte_vide[1]] = jeu[pos-1][position_carte_vide[1]]
                jeu[pos-1][position_carte_vide[1]] = stock
                pos -= 1
            }
        }
        if direction == Directions.haut{ //quand on pousse la carte VERS le haut
            var pos: Int = position_carte_vide[0] //nouvelle variable qui traque la position de la carte vide au court des déplacements
            var stock: Carte
            while pos != (jeu.count-1){
                stock = jeu[pos][position_carte_vide[1]]
                jeu[pos][position_carte_vide[1]] = jeu[pos+1][position_carte_vide[1]]
                jeu[pos+1][position_carte_vide[1]] = stock
                pos += 1
            }
            jeu[pos][position_carte_vide[1]] = carte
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
        jeu[position[0]][position[1]] = Carte(v: -1)    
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

