enum Directions: String {
    case haut = "haut"
    case bas = "bas"
    case droite = "droite"
    case gauche = "gauche"
}


public struct Joueur: Pjoueur, Equatable{
    public var score : Int = 0
    public var plateau : Plateau 

    public init(){
        self.plateau = Plateau()
    }

    public static func == (lhs: Joueur, rhs: Joueur) -> Bool {
        return lhs.score == rhs.score 
    }

    public mutating func selectionner_carte_jeu(position:[Int]) {
        plateau.enlever_carte(position:position)
    }

    mutating func vouloir_pousser_carte(direction: Directions, carte: Carte) {
        plateau.pousser_carte(direction: direction, carte: carte)
    }
}