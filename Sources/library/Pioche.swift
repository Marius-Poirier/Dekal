public struct Pioche: PPioche,CustomStringConvertible {
     var pioche: [Carte] // Propriété pour stocker les cartes, accessible en lecture seule publiquement

    // Initialisation avec une taille définie
    public init(taille: Int) {
        self.pioche = Array(repeating: Carte(v: -1), count: taille)
    }

    public var description: String {
        return "\(pioche)"
    }

    // Enlever une carte à une position donnée
    public mutating func enlever_carte_pioche(position: Int) ->Carte {
        guard position >= 0 && position < pioche.count else {
            print("Erreur : l'emplacement choisi n'est pas valable.")
            return Carte(v:-1)
        }
        let carte:Carte = pioche[position]
        pioche[position] = Carte(v: -1)
        return carte
    }

    // Ajouter une carte à la première position disponible
    public mutating func ajouter_carte_pioche(carte: Carte) {
        var i: Int = 0
        var trouve: Bool = false
        while i < pioche.count && trouve == false {
            if pioche[i].valeur == -1{
                pioche[i] = carte
                trouve = true
            }
            else{
                i = i + 1
            }
        }
        if trouve == false{
            print("Erreur : la pioche est pleine, impossible d'ajouter la carte.")        
        }
    }
}
