protocol PPioche{
    var pioche : [Carte] {get set}//Pioc

    //La fonction enleve une carte de la pioche qui sera mise dans le jeu d'un joueur
    //precondition : la pioche possede au moins une carte
    //postcondition : la pioche a un emplacement vide
    mutating func enlever_carte_pioche(position : Int)->Carte

    //la fonction rajoute une carte dans la pioche
    //precondition : la pioche a au moins un emplacement vide
    //postcondition : la pioche a un emplacement vide en moin
    mutating func ajouter_carte_pioche(carte : Carte) 
}