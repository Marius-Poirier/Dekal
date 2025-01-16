import XCTest

@testable import library

final class PiscineTest: XCTestCase {

    func testCarteInitialisation() {
        // Test initialisation avec une valeur
        let carte = Carte(v: 5)
        XCTAssertEqual(carte.valeur, 5, "La valeur de la carte devrait être 5.")
        XCTAssertFalse(carte.EstVisible, "La carte ne devrait pas être visible par défaut.")
    }

    func testDescriptionCarteVide() {
        // Carte avec valeur par défaut (-1)
        let carte = Carte(v: -1)
        let expectedDescription = "."
        XCTAssertEqual(carte.description, expectedDescription, "La description d'une carte vide devrait être '.'.")
    }

    func testDescriptionCarteVisible() {
        // Carte visible avec une valeur
        var carte = Carte(v: 10)
        carte.EstVisible = true
        let expectedDescription = "10,O"
        XCTAssertEqual(carte.description, expectedDescription, "La description d'une carte visible devrait inclure la valeur et le signe 'O'.")
    }

    func testDescriptionCarteCachee() {
        // Carte cachée avec une valeur
        let carte = Carte(v: 7)
        let expectedDescription = "7,X"
        XCTAssertEqual(carte.description, expectedDescription, "La description d'une carte cachée devrait inclure la valeur et le signe 'X'.")
    }

    func testInitialisationPlateau() {
        // Test de l'initialisation par défaut
        let plateau = Plateau()
        XCTAssertEqual(plateau.jeu.count, 3, "Le plateau doit contenir 3 lignes.")
        XCTAssertEqual(plateau.jeu[0].count, 3, "Chaque ligne doit contenir 3 colonnes.")
        XCTAssertEqual(plateau.position_carte_vide, [-1, -1], "La position de la carte vide par défaut doit être [-1, -1].")
    }

    func testDescriptionPlateau() {
        // Test du rendu du plateau en texte
        let plateau = Plateau()
        let expectedDescription = """
        [., ., .]
        [., ., .]
        [., ., .]
        """
        XCTAssertEqual(plateau.description.trimmingCharacters(in: .whitespacesAndNewlines),
                       expectedDescription.trimmingCharacters(in: .whitespacesAndNewlines),
                       "La description par défaut du plateau doit correspondre.")
    }

    func testDeplacementsPossibles() {
        var plateau = Plateau()

        // Cas 1 : Position centrale
        plateau.position_carte_vide = [1, 1]
        let directionsCentrales = plateau.deplacements_possibles
        XCTAssertTrue(directionsCentrales.contains(.haut), "La direction 'haut' doit être possible au centre.")
        XCTAssertTrue(directionsCentrales.contains(.bas), "La direction 'bas' doit être possible au centre.")
        XCTAssertTrue(directionsCentrales.contains(.gauche), "La direction 'gauche' doit être possible au centre.")
        XCTAssertTrue(directionsCentrales.contains(.droite), "La direction 'droite' doit être possible au centre.")
        XCTAssertEqual(directionsCentrales.count, 4, "Toutes les directions doivent être possibles au centre.")

        // Cas 2 : Coin supérieur gauche
        plateau.position_carte_vide = [0, 0]
        let directionsCoinHautGauche = plateau.deplacements_possibles
        XCTAssertTrue(directionsCoinHautGauche.contains(.bas), "La direction 'bas' doit être possible en haut à gauche.")
        XCTAssertTrue(directionsCoinHautGauche.contains(.droite), "La direction 'droite' doit être possible en haut à gauche.")
        XCTAssertFalse(directionsCoinHautGauche.contains(.haut), "La direction 'haut' ne doit pas être possible en haut à gauche.")
        XCTAssertFalse(directionsCoinHautGauche.contains(.gauche), "La direction 'gauche' ne doit pas être possible en haut à gauche.")
        XCTAssertEqual(directionsCoinHautGauche.count, 2, "Seulement deux directions doivent être possibles en haut à gauche.")

        // Cas 3 : Coin inférieur droit
        plateau.position_carte_vide = [2, 2]
        let directionsCoinBasDroite = plateau.deplacements_possibles
        XCTAssertTrue(directionsCoinBasDroite.contains(.haut), "La direction 'haut' doit être possible en bas à droite.")
        XCTAssertTrue(directionsCoinBasDroite.contains(.gauche), "La direction 'gauche' doit être possible en bas à droite.")
        XCTAssertFalse(directionsCoinBasDroite.contains(.bas), "La direction 'bas' ne doit pas être possible en bas à droite.")
        XCTAssertFalse(directionsCoinBasDroite.contains(.droite), "La direction 'droite' ne doit pas être possible en bas à droite.")
        XCTAssertEqual(directionsCoinBasDroite.count, 2, "Seulement deux directions doivent être possibles en bas à droite.")
    }


    func testPousserCarte() {
        // Test du déplacement d'une carte
        var plateau = Plateau()
        var carte = Carte(v: 5)
        plateau.position_carte_vide = [1, 1]

        plateau.pousser_carte(direction: .droite, carte: &carte)
        XCTAssertEqual(plateau.jeu[1][2].valeur, 5, "La carte doit être déplacée vers la droite.")
        XCTAssertEqual(plateau.position_carte_vide, [1, 2], "La position de la carte vide doit être mise à jour.")
    }

    func testPossibleBougerLigne() {
        // Test de la possibilité de bouger une ligne
        var plateau = Plateau()
        plateau.position_carte_vide = [1, 1]

        XCTAssertTrue(plateau.possible_bouger_ligne(ligne: 1, axe: 0),
                      "Il doit être possible de bouger la ligne où se trouve la carte vide.")
        XCTAssertFalse(plateau.possible_bouger_ligne(ligne: 0, axe: 1),
                       "Il ne doit pas être possible de bouger une ligne qui ne contient pas la carte vide.")
    }

    func testEnleverCarte() {
        // Test de suppression d'une carte
        var plateau = Plateau()
        let position = [1, 1]
        plateau.enlever_carte(position: position)

        XCTAssertEqual(plateau.jeu[1][1].valeur, -2, "La carte à la position [1, 1] doit être marquée comme enlevée.")
        XCTAssertEqual(plateau.position_carte_vide, position, "La position de la carte vide doit être mise à jour.")
    }

    func testCalculScore() {
        // Test du calcul du score
        var plateau = Plateau()
        var paquet: [Carte] = (1...9).map { Carte(v: $0) } // Génération d'un paquet avec des valeurs 1 à 9
        plateau.inititaliser_jeu(paquet: &paquet)

        let expectedScore = (1...9).reduce(0, +) // Score attendu
        XCTAssertEqual(plateau.calcul_score(), expectedScore, "Le score calculé doit correspondre à la somme des valeurs.")
    }

    func testAnnuleValeur() {
        // Test de la méthode `annule_valeur`
        var plateau = Plateau()
        plateau.jeu[0][0] = Carte(v: 1)
        plateau.jeu[0][1] = Carte(v: 1)
        plateau.jeu[1][0] = Carte(v: 2)

        XCTAssertTrue(plateau.annule_valeur(position: [0, 0]),
                      "Les valeurs adjacentes égales doivent annuler la valeur.")
        XCTAssertFalse(plateau.annule_valeur(position: [1, 0]),
                       "Les valeurs non adjacentes ne doivent pas annuler la valeur.")
    }

    func testInitialiserJeu() {
        // Test de l'initialisation du jeu avec un paquet de cartes
        var plateau = Plateau()
        var paquet: [Carte] = (1...9).map { Carte(v: $0) } // Génération d'un paquet avec des valeurs 1 à 9

        plateau.inititaliser_jeu(paquet: &paquet)
        XCTAssertTrue(paquet.isEmpty, "Le paquet doit être vidé après l'initialisation.")
        XCTAssertEqual(plateau.jeu.flatMap { $0 }.map { $0.valeur }, Array(1...9),
                       "Les valeurs sur le plateau doivent correspondre aux valeurs initiales du paquet.")
    }

    // Test de l'initialisation d'un joueur
    func testInitialisationJoueur() {
        let joueur = Joueur(n: "Alice")
        
        XCTAssertEqual(joueur.nom, "Alice", "Le nom du joueur devrait être 'Alice'.")
        XCTAssertEqual(joueur.score, 0, "Le score initial du joueur devrait être 0.")
        XCTAssertEqual(joueur.plateau.position_carte_vide, [-1, -1], "La position initiale de la carte vide devrait être [-1, -1].")
    }

    // Test de l'égalité entre deux joueurs
    func testJoueursEgalite() {
        let joueur1 = Joueur(n: "Alice")
        let joueur2 = Joueur(n: "Alice")
        let joueur3 = Joueur(n: "Bob")
        
        XCTAssertEqual(joueur1, joueur2, "Deux joueurs avec le même nom et score devraient être égaux.")
        XCTAssertNotEqual(joueur1, joueur3, "Deux joueurs avec des noms différents ne devraient pas être égaux.")
    }

    // Test de l'enlèvement d'une carte sur le plateau
    func testEnleverCarteJoueur() {
        var joueur = Joueur(n: "Alice")
        let position = [1, 1]
        
        // Initialisation de la position de la carte vide
        joueur.plateau.jeu[position[0]][position[1]] = Carte(v: 5)
        joueur.plateau.enlever_carte(position: position)
        
        XCTAssertEqual(joueur.plateau.jeu[position[0]][position[1]].valeur, -2, "La carte à la position donnée devrait être marquée comme enlevée.")
        XCTAssertEqual(joueur.plateau.position_carte_vide, position, "La position de la carte vide devrait être mise à jour.")
    }


    // Test de la description du joueur
    func testDescription() {
        let joueur = Joueur(n: "Alice")
        let descriptionAttendue = "Alice,0,\(joueur.plateau)"
        
        XCTAssertEqual(joueur.description, descriptionAttendue, "La description du joueur devrait correspondre au format attendu.")
    }

    // Test de l'énumération Directions
    func testEnumDirections() {
        let directions: [Directions] = [.haut, .bas, .droite, .gauche]
        
        XCTAssertEqual(directions.count, 4, "L'énumération Directions devrait avoir 4 cas.")
        XCTAssertTrue(directions.contains(.haut), "Directions devrait contenir le cas 'haut'.")
        XCTAssertTrue(directions.contains(.bas), "Directions devrait contenir le cas 'bas'.")
        XCTAssertTrue(directions.contains(.droite), "Directions devrait contenir le cas 'droite'.")
        XCTAssertTrue(directions.contains(.gauche), "Directions devrait contenir le cas 'gauche'.")
    }

    // Test de l'initialisation de la pioche
    func testInitialisationPioche() {
        let pioche = Pioche(taille: 5)

        XCTAssertEqual(pioche.pioche.count, 5, "La pioche devrait avoir exactement 5 cartes.")
        XCTAssertTrue(pioche.pioche.allSatisfy { $0.valeur == -1 }, "Toutes les cartes de la pioche devraient être initialisées à une valeur de -1.")
    }


    // Test de l'ajout d'une carte
    func testAjouterCarte() {
        var pioche = Pioche(taille: 3)
        let carte = Carte(v: 10)

        XCTAssertNoThrow(try pioche.ajouter_carte_pioche(carte: carte))
        XCTAssertEqual(pioche.pioche[0].valeur, 10, "La première position libre de la pioche devrait contenir la carte ajoutée.")
    }

    // Test de la suppression d'une carte
    func testEnleverCartePioche() {
        var pioche = Pioche(taille: 3)
        let carte = Carte(v: 15)

        XCTAssertNoThrow(try pioche.ajouter_carte_pioche(carte: carte))
        let carteRetiree = try? pioche.enlever_carte_pioche(position: 0)

        XCTAssertEqual(carteRetiree?.valeur, 15, "La carte retirée devrait correspondre à celle ajoutée à la première position.")
        XCTAssertEqual(pioche.pioche[0].valeur, -1, "La position dans la pioche devrait être vide après la suppression.")
    }

    // Test de l'initialisation de la partie
    func testInitialisationPartie() {
        let joueur1 = Joueur(n: "Alice")
        let joueur2 = Joueur(n: "Bob")
        let partie = Partie(quiJoue: joueur1, joueurs: [joueur1, joueur2])
        
        XCTAssertEqual(partie.quiJoue.nom, "Alice", "Le joueur actif devrait être 'Alice'.")
        XCTAssertEqual(partie.nombreDeTourRestant, 9, "Le nombre de tours restants devrait être initialisé à 9.")
        XCTAssertEqual(partie.joueurs.count, 2, "La partie devrait contenir deux joueurs.")
        XCTAssertEqual(partie.pioche.pioche.count, 2, "La taille de la pioche devrait correspondre au nombre de joueurs.")
    }

    // Test de la méthode savoirQuiJoue
    func testSavoirQuiJoue() {
        let joueur1 = Joueur(n: "Alice")
        let joueur2 = Joueur(n: "Bob")
        let partie = Partie(quiJoue: joueur1, joueurs: [joueur1, joueur2])
        
        XCTAssertEqual(partie.savoirQuiJoue().nom, "Alice", "La méthode savoirQuiJoue devrait retourner le joueur actif.")
    }

    // Test de la méthode modifierNombreDeTourRestant
    func testModifierNombreDeTourRestant() {
        let joueur1 = Joueur(n: "Alice")
        let joueur2 = Joueur(n: "Bob")
        var partie = Partie(quiJoue: joueur1, joueurs: [joueur1, joueur2])
        
        partie.modifierNombreDeTourRestant()
        XCTAssertEqual(partie.nombreDeTourRestant, 8, "Le nombre de tours restants devrait diminuer de 1 après l'appel à modifierNombreDeTourRestant.")
    }

    // Test de la gestion des phases de jeu
    func testModifierPhaseDeJeu() {
        let joueur1 = Joueur(n: "Alice")
        let joueur2 = Joueur(n: "Bob")
        var partie = Partie(quiJoue: joueur1, joueurs: [joueur1, joueur2])
        
        partie.modifierPhaseDeJeu()
        XCTAssertEqual(partie.phaseDeJeu, .decale, "Après une modification, la phase devrait passer de .pioche à .decale.")
        
        partie.modifierPhaseDeJeu()
        XCTAssertEqual(partie.phaseDeJeu, .finTour, "Après une modification, la phase devrait passer de .decale à .finTour.")
        
        partie.modifierPhaseDeJeu()
        XCTAssertEqual(partie.phaseDeJeu, .pioche, "Après une modification, la phase devrait revenir à .pioche.")
    }

    // Test de la méthode ProchainJoueur
    func testProchainJoueur() {
        let joueur1 = Joueur(n: "Alice")
        let joueur2 = Joueur(n: "Bob")
        var partie = Partie(quiJoue: joueur1, joueurs: [joueur1, joueur2])
        
        let prochainJoueur = partie.ProchainJoueur()
        XCTAssertEqual(prochainJoueur.nom, "Bob", "Le joueur actif devrait passer de 'Alice' à 'Bob'.")
        
        let prochainJoueur2 = partie.ProchainJoueur()
        XCTAssertEqual(prochainJoueur2.nom, "Alice", "Le joueur actif devrait revenir à 'Alice' après 'Bob'.")
    }

    // Test de la description de la partie
    func testDescriptionPartie() {
        let joueur1 = Joueur(n: "Alice")
        let joueur2 = Joueur(n: "Bob")
        let partie = Partie(quiJoue: joueur1, joueurs: [joueur1, joueur2])
        
        let descriptionAttendue = "joueur actif: Alice, nb de tours restants: 9, phase: pioche"
        XCTAssertEqual(partie.description, descriptionAttendue, "La description de la partie devrait refléter son état actuel.")
    }
}
