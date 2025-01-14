protocol PPlateau{
    var jeu :[[Carte]] {get set}
    var position_carte_vide: [Int] {get set} 


    //décale la ligne concernée dans la bonne direcrtion et insère une nouvelle carte 
    //précondition: la ligne doit pouvoir être bougée -> possible_bouger_ligne == true
    //postcondition: la carte insérée doit être face visible
    mutating func pousser_carte(direction: Directions, carte:inout Carte)

    //renvoie true si on peut bouger la ligne, false sinon
    func possible_bouger_ligne(ligne: Int, axe: Int) -> Bool

    //enlève une carte du jeu et la met dans la pioche
    //précondition: le jeu contient pas d'emplacement vide, la pioche contient au moins 1 emplacement vide
    //postcondition: le jeu contient un emplacement vide
    mutating func enlever_carte(position:[Int])

    //calcul le score actuel du plateau
    //précondition: le jeu contient pas d'emplacement vide
    //postcondition: score >= 0
    //résultat: score: Int
    func calcul_score() -> Int

    //renvoie true si la carte a une carte adjacente de même valeur, false sinon
    //précondition: le jeu contient pas d'emplacement vide
    func annule_valeur(position:[Int]) -> Bool

    //initialse le jeu en prenant les 9 premières cartes du paquet
    mutating func inititaliser_jeu(paquet: inout [Carte])
}
