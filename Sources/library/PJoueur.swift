protocol Pjoueur{
    var score: Int {get set} //le score du joueur
    var plateau : Plateau {get set} //le plateau du joueur

    //selectionne une carte du jeu qui sera ensuite déplacée dans la pioche
    //précondition: la carte est sur le plateau et face cachée 
    mutating func selectionner_carte_jeu(position:[Int]) 

    //demande au plateau de décaler la carte
    //précondition:la carte sélectionnée doit être dans la pioche
    mutating func vouloir_pousser_carte(direction: Directions, carte:inout Carte)
}
