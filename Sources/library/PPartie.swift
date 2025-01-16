//Determine les phases de jeu 
enum PhaseDeJeu {
    case pioche
    case decale
    case finTour
}

protocol PPartie {
    var quiJoue : Joueur {get set} //Determine a qui c'est le tour
    var joueurs : [Joueur] {get set} //Liste de joueur qui joue 
    var nombreDeTourRestant : Int {get set}//Nombre de tour avant la fin de la partie
    var phaseDeJeu : PhaseDeJeu {get set}//Donne la phase de jeu actuel 
    var indice_premier: Int {get set} //indice du premier joueur a jouer ce tour 

    //Renvoit le prochain joueur qui va jouer 
    mutating func ProchainJoueur() -> Joueur

    //Renvoit le joueur qui joue
    func savoirQuiJoue() -> Joueur

    //Renvoit le nombre de tour restant
    func savoirNombreDeTourRestant()->Int

    //Modifie le nombre de tour restant avant la fin de la partie
    mutating func modifierNombreDeTourRestant()

    //Modifie la phase du jeu
    mutating func modifierPhaseDeJeu()

    //Enleve une carte d'un joueur pour la placer dans la pioche
    mutating func enlever_carte_joueur(position:[Int], joueur:Int)
}