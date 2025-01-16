public enum Directions {
    case haut
    case bas
    case droite
    case gauche
}

public struct Joueur: Pjoueur, Equatable,CustomStringConvertible{
    public var score : Int = 0
    public var plateau : Plateau 
    public let nom: String

    public var description: String {
        return "\(nom),\(score),\(plateau)"
    }

    public init(n:String){
        self.plateau = Plateau()
        self.nom = n
    }

    public static func == (lhs: Joueur, rhs: Joueur) -> Bool {
        return lhs.score == rhs.score && lhs.nom == rhs.nom
    }

    //Sert a rien?
    public mutating func selectionner_carte_jeu(position:[Int]) {
        plateau.enlever_carte(position:position)
    }

    //Sert a rien?
    mutating func vouloir_pousser_carte(direction: Directions, carte:inout Carte) {
        plateau.pousser_carte(direction: direction, carte: &carte)
    }
}