//type le plus haut, gère le deroulement de la partie, transmet les actions a effectuer aux autres types et fait le lien entre la pioche et le plateau
//gère aussi l'initialisation de la pioche
public struct Partie : PPartie,CustomStringConvertible{
    public var quiJoue: Joueur
    public var nombreDeTourRestant: Int = 16
    var phaseDeJeu: PhaseDeJeu = PhaseDeJeu.pioche
    public var joueurs : [Joueur]
    public var pioche : Pioche 
    public var indice_premier: Int

    public var description: String {
        return "joueur actif: \(quiJoue.nom), nb de tours restants: \(nombreDeTourRestant), phase: \(phaseDeJeu)"
    }

    public init(quiJoue: Joueur,joueurs : [Joueur]){
        self.quiJoue = quiJoue
        self.joueurs = joueurs
        self.pioche = Pioche(taille: joueurs.count)
        self.indice_premier = 0
    }

    public mutating func enlever_carte_joueur(position:[Int], joueur:Int){
        pioche.ajouter_carte_pioche(carte:joueurs[joueur].plateau.obtenirJeu()[position[0]][position[1]])
        joueurs[joueur].plateau.enlever_carte(position: position)
    }

    public mutating func modifierNombreDeTourRestant() {
        nombreDeTourRestant -= 1
    }

    public func savoirQuiJoue() -> Joueur {
        return quiJoue
    }

    public func savoirNombreDeTourRestant() -> Int {
        return nombreDeTourRestant
    }

    public func distribuer() -> [Carte]{
        var paquet_carte: [Carte] = []
        for _ in 1...10{
            for j: Int in 1...10{
                paquet_carte.append(Carte(v: j))
            }
        paquet_carte.shuffle()
        }
        return paquet_carte
    }
}


