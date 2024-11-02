import Foundation

public struct Partie : PPartie{
    public var quiJoue: Joueur
    public var nombreDeTourRestant: Int = 9
    var phaseDeJeu: PhaseDeJeu = PhaseDeJeu.pioche
    public var joueurs : [Joueur]

    public init(quiJoue: Joueur,joueurs : [Joueur]){
        self.quiJoue = quiJoue
        self.joueurs = joueurs
    }

    public func sontEgal(joueur1: Joueur, joueur2: Joueur) -> Bool {
        return joueur1 == joueur2 // Comparaison entre les joueurs
    }

    public mutating func ProchainJoueur() -> Joueur {
        var i = 0
        // On cherche l'indice du joueur actuel
        while i < joueurs.count && !sontEgal(joueur1: joueurs[i], joueur2: quiJoue) {
            i += 1
        }

        // On passe au joueur suivant
        if i == joueurs.count - 1 {
            quiJoue = joueurs[0]
        } else {
            quiJoue = joueurs[i + 1]
        }
        return quiJoue
    }

    public mutating func modifierNombreDeTourRestant() {
        if phaseDeJeu == .finTour {
            nombreDeTourRestant -= 1
        }
    }

    public mutating func modifierPhaseDeJeu() {
        switch phaseDeJeu {
        case .pioche:
            phaseDeJeu = .decale
        case .decale:
            phaseDeJeu = .finTour
        case .finTour:
            phaseDeJeu = .pioche
        }
    }

    public func savoirQuiJoue() -> Joueur {
        return quiJoue
    }

    public func savoirNombreDeTourRestant() -> Int {
        return nombreDeTourRestant
    }

    //Ajouter dans PPartie
    public func distribuer() -> [Carte]{
        var paquet_carte: [Carte] = []
        for _ in 1...10{
            for j: Int in 1...10{
                paquet_carte.append(Carte(v: j))
            }
        }
        return paquet_carte 
    }

    //Ajouter dans PPartie
    public func CreeLesJeux(Cartes:inout [Carte]) ->[[Carte]]{
        var jeuJoueur: [[Carte]] = Array(repeating: Array(repeating: Carte(v:-1), count: 3), count: 3)
        for i in 0..<3{
            for j in 0..<3{
                let randomInt = i*j//Int(arc4random_uniform(UInt32(Cartes.count)))
                jeuJoueur[i][j]=Cartes[i]
                Cartes.remove(at : randomInt)
            }
        }
        return jeuJoueur
    }

}