//type qui gère la pioche, 2 fonctionalités: ajouter et enlever une carte
public struct Pioche: PPioche,CustomStringConvertible {
     private(set) var pioche: [Carte] // Propriété pour stocker les cartes, accessible en lecture seule publiquement

    // Initialisation avec une taille définie
    public init(taille: Int) {
        self.pioche = Array(repeating: Carte(v: -1), count: taille)
    }

    public var description: String {
        return "\(pioche)"
    }

    public func obtenirPioche() -> [Carte] {
        return pioche
    }

    public mutating func enlever_carte_pioche(position: Int) -> Carte {
        while true {
            // Vérifie que l'indice est dans les limites
            if position >= 0 && position < pioche.count {
                let carte = pioche[position]
                if carte.valeur != -1 { // Vérifie que la carte n'est pas vide
                    pioche[position] = Carte(v: -1)
                    return carte
                } else {
                    print("Erreur : La carte choisie est vide.")
                }
            } else {
                print("Erreur : l'emplacement choisi n'est pas valable.")
            }

            // Demande une nouvelle entrée à l'utilisateur
            print("Veuillez entrer une nouvelle position valide :")
            if let input = readLine(), let nouvellePosition = Int(input) {
                return enlever_carte_pioche(position: nouvellePosition)
            }
        }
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
