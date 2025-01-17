public enum Directions {
    case haut
    case bas
    case droite
    case gauche
}

//type joueur qui gère le nom des joueurs, leur scores et leur plateaux respectifs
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

    public mutating func selectionner_carte_jeu(position:[Int]) {
        plateau.enlever_carte(position:position)
    }

    mutating func vouloir_pousser_carte(direction: Directions, carte:inout Carte) {
        plateau.pousser_carte(direction: direction, carte: &carte)
    }
}