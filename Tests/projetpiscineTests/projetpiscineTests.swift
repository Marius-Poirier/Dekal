import XCTest
@testable import library

final class CarteTests: XCTestCase {
    
    func testInitialisation() {
        let carte: Carte = Carte(v: 5)
        XCTAssertEqual(carte.valeur, 5, "La valeur initiale de 'valeur' devrait être correctement définie.")
        XCTAssertFalse(carte.EstVisible, "'EstVisible' devrait être faux par défaut.")
    }
    
    func testDescriptionAvecValeurMoinsUn() {
        let carte: Carte = Carte(v: -1)
        XCTAssertEqual(carte.description, ".", "Quand 'valeur' est -1, 'description' devrait retourner '.'.")
    }
    
    func testDescriptionQuandVisible() {
        var carte: Carte = Carte(v: 10)
        carte.EstVisible = true
        XCTAssertEqual(carte.description, "10,O", "La 'description' devrait inclure la valeur et 'O' quand elle est visible.")
    }
    
    func testDescriptionQuandNonVisible() {
        var carte: Carte = Carte(v: 10)
        carte.EstVisible = false
        XCTAssertEqual(carte.description, "10,X", "La 'description' devrait inclure la valeur et 'X' quand elle n'est pas visible.")
    }
    
    func testChangementDeVisibilite() {
        var carte: Carte = Carte(v: 15)
        
        carte.EstVisible = true
        XCTAssertTrue(carte.EstVisible, "'EstVisible' devrait être vrai après l'avoir défini à vrai.")
        
        carte.EstVisible = false
        XCTAssertFalse(carte.EstVisible, "'EstVisible' devrait être faux après l'avoir défini à faux.")
    }
}

final class PlateauTests: XCTestCase {

    func testInitialisationPlateau() {
        let plateau = Plateau()
        for ligne in plateau.jeu {
            for carte in ligne {
                XCTAssertEqual(carte.valeur, -1, "Toutes les cartes doivent être initialisées à -1.")
            }
        }
        XCTAssertEqual(plateau.position_carte_vide, [-1, -1], "La position de la carte vide doit être initialisée à [-1, -1].")
    }

    func testDescriptionPlateau() {
        let plateau = Plateau()
        let description = plateau.description
        XCTAssertTrue(description.contains("."), "La description du plateau doit inclure des représentations de cartes.")
    }

    func testPousserCarteDroite() {
        var plateau = Plateau()
        plateau.position_carte_vide = [0, 1]
        let carte = Carte(v: 5)
        plateau.pousser_carte(direction: .droite, carte: carte)

        XCTAssertEqual(plateau.jeu[0][2].valeur, 5, "La carte insérée devrait être positionnée à la fin de la ligne.")
    }

    func testPousserCarteGauche() {
        var plateau = Plateau()
        plateau.position_carte_vide = [0, 1]
        let carte = Carte(v: 7)
        plateau.pousser_carte(direction: .gauche, carte: carte)

        XCTAssertEqual(plateau.jeu[0][0].valeur, 7, "La carte insérée devrait être positionnée au début de la ligne.")
    }

    func testPossibleBougerLigne() {
        var plateau = Plateau()
        plateau.position_carte_vide = [1, 2]

        XCTAssertTrue(plateau.possible_bouger_ligne(ligne: 1, axe: 0), "Le mouvement sur la ligne de la carte vide devrait être possible.")
        XCTAssertFalse(plateau.possible_bouger_ligne(ligne: 0, axe: 0), "Le mouvement sur une autre ligne que celle de la carte vide ne devrait pas être possible.")
    }

    func testEnleverCarte() {
        var plateau = Plateau()
        plateau.jeu[1][1] = Carte(v: 8)
        plateau.enlever_carte(position: [1, 1])

        XCTAssertEqual(plateau.jeu[1][1].valeur, -1, "La carte à la position spécifiée devrait être remplacée par une carte avec une valeur de -1.")
    }

    func testCalculScore() {
        var plateau = Plateau()
        plateau.jeu = [
            [Carte(v: 2), Carte(v: 3), Carte(v: 4)],
            [Carte(v: 5), Carte(v: 6), Carte(v: 7)],
            [Carte(v: 8), Carte(v: 9), Carte(v: 10)]
        ]

        let score = plateau.calcul_score()
        XCTAssertEqual(score, 54, "Le score total calculé doit être correct.")
    }

    func testAnnuleValeur() {
        var plateau = Plateau()
        plateau.jeu = [
            [Carte(v: 1), Carte(v: 2), Carte(v: 3)],
            [Carte(v: 4), Carte(v: 5), Carte(v: 5)],
            [Carte(v: 6), Carte(v: 7), Carte(v: 8)]
        ]

        XCTAssertTrue(plateau.annule_valeur(position: [1, 1]), "Les cartes adjacentes avec la même valeur doivent annuler la valeur.")
        XCTAssertTrue(plateau.annule_valeur(position: [1, 2]), "Les cartes adjacentes avec la même valeur doivent annuler la valeur.")
        XCTAssertFalse(plateau.annule_valeur(position: [0, 0]), "Les cartes sans correspondance adjacente ne doivent pas annuler la valeur.")
    }


    func testInitialiserJeu() {
        var plateau = Plateau()
        var paquet = [
            Carte(v: 1), Carte(v: 2), Carte(v: 3),
            Carte(v: 4), Carte(v: 5), Carte(v: 6),
            Carte(v: 7), Carte(v: 8), Carte(v: 9)
        ]

        plateau.inititaliser_jeu(paquet: &paquet)

        XCTAssertEqual(plateau.jeu[0][0].valeur, 1, "La première carte du paquet doit être placée en [0,0].")
        XCTAssertEqual(plateau.jeu[2][2].valeur, 9, "La dernière carte du paquet doit être placée en [2,2].")
        XCTAssertTrue(paquet.isEmpty, "Le paquet doit être vide après initialisation.")
    }
}

final class JoueurTests: XCTestCase {
    
    func testInitialisationJoueur() {
        let joueur = Joueur(n: "Alice")
        
        XCTAssertEqual(joueur.nom, "Alice", "Le nom du joueur doit être correctement initialisé.")
        XCTAssertEqual(joueur.score, 0, "Le score initial doit être 0.")
        XCTAssertEqual(joueur.plateau.jeu.count, 3, "Le plateau doit avoir 3 lignes.")
        XCTAssertEqual(joueur.plateau.jeu[0].count, 3, "Chaque ligne du plateau doit avoir 3 colonnes.")
    }
    
    func testEgaliteJoueurs() {
        let joueur1 = Joueur(n: "Bob")
        var joueur2 = Joueur(n: "Bob")
        
        XCTAssertTrue(joueur1 == joueur2, "Deux joueurs avec le même score doivent être égaux.")
        
        joueur2.score = 10
        XCTAssertFalse(joueur1 == joueur2, "Deux joueurs avec des scores différents ne doivent pas être égaux.")
    }
    
    func testSelectionnerCarte() {
        var joueur = Joueur(n: "Alice")
        
        let carte = Carte(v: 5)
        joueur.plateau.jeu[1][1] = carte
        joueur.selectionner_carte_jeu(position: [1, 1])
        
        XCTAssertEqual(joueur.plateau.jeu[1][1].valeur, -1, "La carte à la position [1, 1] doit être remplacée par une carte vide après la sélection.")
    }
    
    func testPousserCarte() {
        var joueur = Joueur(n: "Alice")
        
        let carte = Carte(v: 10)
        joueur.plateau.position_carte_vide = [0, 0]
        joueur.vouloir_pousser_carte(direction: .droite, carte: carte)
        
        XCTAssertEqual(joueur.plateau.jeu[0][2].valeur, 10, "La carte doit être poussée correctement sur le plateau.")
    }
    
    func testDescription() {
        let joueur = Joueur(n: "Alice")
        let description = "\(joueur)"
        
        XCTAssertTrue(description.contains("Alice"), "La description doit contenir le nom du joueur.")
        XCTAssertTrue(description.contains("0"), "La description doit contenir le score initial du joueur.")
    }
}

final class PiocheTests: XCTestCase {

    func testInitialisationPioche() {
        let pioche = Pioche(taille: 5)
        XCTAssertEqual(pioche.pioche.count, 5)
        XCTAssertTrue(pioche.pioche.allSatisfy { $0.valeur == -1 })
    }

    func testEnleverCartePioche() {
        var pioche = Pioche(taille: 3)
        pioche.pioche[1] = Carte(v: 10)
        pioche.enlever_carte_pioche(position: 1)
        XCTAssertEqual(pioche.pioche[1].valeur, -1)
    }

    func testEnleverCartePositionInvalide() {
        var pioche = Pioche(taille: 3)
        pioche.enlever_carte_pioche(position: 5) // Hors des limites
        XCTAssertEqual(pioche.pioche.count, 3)
        XCTAssertTrue(pioche.pioche.allSatisfy { $0.valeur == -1 })
    }

    func testAjouterCartePioche() {
        var pioche = Pioche(taille: 3)
        let carte = Carte(v: 5)
        pioche.ajouter_carte_pioche(carte: carte)
        XCTAssertEqual(pioche.pioche[0].valeur, 5)
    }

    func testAjouterCartePiochePleine() {
        var pioche = Pioche(taille: 2)
        let carte1 = Carte(v: 3)
        let carte2 = Carte(v: 6)
        let carte3 = Carte(v: 9)
        pioche.ajouter_carte_pioche(carte: carte1)
        pioche.ajouter_carte_pioche(carte: carte2)
        pioche.ajouter_carte_pioche(carte: carte3) // Pioche pleine
        XCTAssertEqual(pioche.pioche[0].valeur, 3)
        XCTAssertEqual(pioche.pioche[1].valeur, 6)
    }
}

final class PartieTests: XCTestCase {

    func testInitialisationPartie() {
        let joueur1 = Joueur(n: "Alice")
        let joueur2 = Joueur(n: "Bob")
        let partie = Partie(quiJoue: joueur1, joueurs: [joueur1, joueur2])
        
        XCTAssertEqual(partie.quiJoue.nom, "Alice")
        XCTAssertEqual(partie.joueurs.count, 2)
        XCTAssertEqual(partie.pioche.pioche.count, 2)
        XCTAssertEqual(partie.nombreDeTourRestant, 9)
        XCTAssertEqual(partie.phaseDeJeu, .pioche)
    }

    func testProchainJoueur() {
        let joueur1 = Joueur(n: "Alice")
        let joueur2 = Joueur(n: "Bob")
        var partie = Partie(quiJoue: joueur1, joueurs: [joueur1, joueur2])
        
        let prochainJoueur = partie.ProchainJoueur()
        XCTAssertEqual(prochainJoueur.nom, "Bob")
        
        let suivantJoueur = partie.ProchainJoueur()
        XCTAssertEqual(suivantJoueur.nom, "Alice")
    }

    func testModifierNombreDeTourRestant() {
        let joueur1 = Joueur(n: "Alice")
        let joueur2 = Joueur(n: "Bob")
        var partie = Partie(quiJoue: joueur1, joueurs: [joueur1, joueur2])
        
        partie.phaseDeJeu = .finTour
        partie.modifierNombreDeTourRestant()
        XCTAssertEqual(partie.nombreDeTourRestant, 8)
    }

    func testModifierPhaseDeJeu() {
        let joueur1 = Joueur(n: "Alice")
        let joueur2 = Joueur(n: "Bob")
        var partie = Partie(quiJoue: joueur1, joueurs: [joueur1, joueur2])
        
        partie.modifierPhaseDeJeu()
        XCTAssertEqual(partie.phaseDeJeu, .decale)
        
        partie.modifierPhaseDeJeu()
        XCTAssertEqual(partie.phaseDeJeu, .finTour)
        
        partie.modifierPhaseDeJeu()
        XCTAssertEqual(partie.phaseDeJeu, .pioche)
    }

    func testEnleverCarteJoueur() {
        var joueur1 = Joueur(n: "Alice")
        joueur1.plateau.jeu[0][0] = Carte(v: 5)
        var partie = Partie(quiJoue: joueur1, joueurs: [joueur1])
        
        partie.enlever_carte_joueur(position: [0, 0], joueur: 0)
        XCTAssertEqual(partie.pioche.pioche[0].valeur, 5)
        XCTAssertEqual(partie.joueurs[0].plateau.jeu[0][0].valeur, -1)
    }

    func testSavoirQuiJoue() {
        let joueur1 = Joueur(n: "Alice")
        let joueur2 = Joueur(n: "Bob")
        let partie = Partie(quiJoue: joueur1, joueurs: [joueur1, joueur2])
        
        let quiJoue = partie.savoirQuiJoue()
        XCTAssertEqual(quiJoue.nom, "Alice")
    }

    func testSavoirNombreDeTourRestant() {
        let joueur1 = Joueur(n: "Alice")
        let joueur2 = Joueur(n: "Bob")
        let partie = Partie(quiJoue: joueur1, joueurs: [joueur1, joueur2])
        
        XCTAssertEqual(partie.savoirNombreDeTourRestant(), 9)
    }

    func testDistribuer() {
        let joueur1 = Joueur(n: "Alice")
        let joueur2 = Joueur(n: "Bob")
        let partie = Partie(quiJoue: joueur1, joueurs: [joueur1, joueur2])
        
        let paquet = partie.distribuer()
        XCTAssertEqual(paquet.count, 100)
        XCTAssertTrue(paquet.allSatisfy { $0.valeur >= 1 && $0.valeur <= 10 })
    }
}
