import XCTest
@testable import library

final class CarteTests: XCTestCase {

    func testCarteDefaultInitialization() {
        let carte = Carte(v: -1)
        XCTAssertEqual(carte.valeur, -1, "La valeur par défaut doit être -1.")
        XCTAssertFalse(carte.EstVisible, "La carte doit être cachée par défaut.")
    }

    func testCarteInitializationWithValue() {
        let carte = Carte(v: 5)
        XCTAssertEqual(carte.valeur, 5, "La valeur de la carte doit être égale à celle passée à l'initialisation.")
        XCTAssertFalse(carte.EstVisible, "La carte doit être cachée après l'initialisation.")
    }

    func testCarteDescriptionEmpty() {
        let carte = Carte(v: -1)
        XCTAssertEqual(carte.description, ".", "La description d'une carte vide doit être '.'.")
    }

    func testCarteDescriptionVisible() {
        var carte = Carte(v: 10)
        carte.EstVisible = true
        XCTAssertEqual(carte.description, "10,O", "La description d'une carte visible doit inclure sa valeur suivie de 'O'.")
    }

    func testCarteDescriptionHidden() {
        let carte = Carte(v: 7)
        XCTAssertEqual(carte.description, "7,X", "La description d'une carte cachée doit inclure sa valeur suivie de 'X'.")
    }
}

final class PlateauTests: XCTestCase {
    
    func testInitialisationPlateau() {
        // Initialisation d'un plateau vide
        let plateau = Plateau()
        let jeuInitial = plateau.obtenirJeu()
        
        // Vérifier que le plateau est initialisé avec des cartes ayant la valeur -1
        for ligne in jeuInitial {
            for carte in ligne {
                XCTAssertEqual(carte.valeur, -1, "Chaque carte doit être initialisée à -1")
            }
        }
    }
    
    func testMettreAJourCarte() {
        // Initialisation du plateau
        var plateau = Plateau()
        let nouvelleCarte = Carte(v: 5) // Créer une carte avec une valeur spécifique
        
        // Mise à jour d'une carte à une position donnée
        plateau.mettreAJourCarte(ligne: 2, colonne: 3, carte: nouvelleCarte)
        let jeuApresModification = plateau.obtenirJeu()
        
        // Vérifier que la carte à cette position a été mise à jour
        XCTAssertEqual(jeuApresModification[2][3].valeur, 5, "La carte à la position (2, 3) doit être mise à jour avec la valeur 5")
    }
    
    func testDeplacementsPossibles() {
        // Initialisation du plateau
        var plateau = Plateau()
        
        // Initialisation de la position de la carte vide
        plateau.position_carte_vide = [0, 0]
        
        // Vérification des déplacements possibles
        XCTAssertEqual(plateau.deplacements_possibles, [.bas, .droite], "Les seuls déplacements possibles sont bas et droite")
    }
    
    func testPousserCarte() {
        // Initialisation du plateau
        var plateau = Plateau()
        plateau.position_carte_vide = [0, 0]
        
        // Ajouter une carte à la position vide
        var carte = Carte(v: 10)
        plateau.mettreAJourCarte(ligne: 0, colonne: 1, carte: carte)
        
        // Pousser la carte à droite
        plateau.pousser_carte(direction: .droite, carte: &carte)
        
        // Vérifier que la carte vide a avancé
        XCTAssertEqual(plateau.position_carte_vide, [0, 1], "La position de la carte vide doit se déplacer à droite")
    }
    
    func testCalculScore() {
        // Initialisation du plateau
        var plateau = Plateau()
        
        // Ajouter des cartes au plateau
        plateau.mettreAJourCarte(ligne: 0, colonne: 0, carte: Carte(v: 5))
        plateau.mettreAJourCarte(ligne: 0, colonne: 1, carte: Carte(v: 10))
        plateau.mettreAJourCarte(ligne: 1, colonne: 0, carte: Carte(v: 3))
        
        // Calcul du score
        let score = plateau.calcul_score()
        
        // Vérification du score
        XCTAssertEqual(score, 18, "Le score devrait être la somme des valeurs des cartes (5 + 10 + 3 = 18)")
    }
    
    func testInitialiserJeu() {
        // Créer un paquet de cartes
        var paquet: [Carte] = (1...16).map { Carte(v: $0) }
        
        // Initialisation du plateau
        var plateau = Plateau()
        plateau.inititaliser_jeu(paquet: &paquet)
        
        // Vérification de l'état du jeu après initialisation
        let jeuApresInitialisation = plateau.obtenirJeu()
        var valeursInitiales: [Int] = []
        for ligne in jeuApresInitialisation {
            for carte in ligne {
                valeursInitiales.append(carte.valeur)
            }
        }
        
        XCTAssertEqual(valeursInitiales.sorted(), Array(1...16), "Le plateau doit contenir les cartes du paquet après initialisation")
    }
    
    func testEnleverCarte() {
        // Initialisation du plateau
        var plateau = Plateau()
        plateau.mettreAJourCarte(ligne: 1, colonne: 1, carte: Carte(v: 5))
        
        // Enlever une carte
        plateau.enlever_carte(position: [1, 1])
        
        // Vérification
        let jeuApresSuppression = plateau.obtenirJeu()
        XCTAssertEqual(jeuApresSuppression[1][1].valeur, -2, "La carte à la position (1, 1) doit avoir une valeur de -2 après suppression")
    }
}

final class JoueurTests: XCTestCase {
    
    func testInitialisationJoueur() {
        // Initialisation d'un joueur
        let joueur = Joueur(n: "Alice")
        
        // Vérifications
        XCTAssertEqual(joueur.nom, "Alice", "Le nom du joueur doit être initialisé correctement.")
        XCTAssertEqual(joueur.score, 0, "Le score initial du joueur doit être 0.")
        
        let plateauInitial = joueur.plateau.obtenirJeu()
        for ligne in plateauInitial {
            for carte in ligne {
                XCTAssertEqual(carte.valeur, -1, "Chaque carte du plateau doit être initialisée à -1.")
            }
        }
    }
    
    func testDescription() {
        // Initialisation d'un joueur
        let joueur = Joueur(n: "Bob")
        
        // Vérification de la description
        let description = joueur.description
        XCTAssertTrue(description.contains("Bob"), "La description doit inclure le nom du joueur.")
        XCTAssertTrue(description.contains("0"), "La description doit inclure le score initial du joueur.")
    }
    
    func testEquatable() {
        // Création de deux joueurs identiques
        let joueur1 = Joueur(n: "Alice")
        let joueur2 = Joueur(n: "Alice")
        
        // Création d'un joueur différent
        let joueur3 = Joueur(n: "Bob")
        
        // Vérification des comparaisons
        XCTAssertEqual(joueur1, joueur2, "Deux joueurs avec le même nom et score doivent être égaux.")
        XCTAssertNotEqual(joueur1, joueur3, "Deux joueurs avec des noms différents ne doivent pas être égaux.")
    }
    
    func testSelectionnerCarteJeu() {
        // Initialisation d'un joueur
        var joueur = Joueur(n: "Alice")
        
        // Ajout d'une carte au plateau
        joueur.plateau.mettreAJourCarte(ligne: 1, colonne: 1, carte: Carte(v: 5))
        
        // Sélection d'une carte
        joueur.selectionner_carte_jeu(position: [1, 1])
        
        // Vérification que la carte a été supprimée
        let carteApresSuppression = joueur.plateau.obtenirJeu()[1][1]
        XCTAssertEqual(carteApresSuppression.valeur, -2, "La carte sélectionnée doit être marquée comme supprimée avec la valeur -2.")
    }
    
    func testScoreModification() {
        // Initialisation d'un joueur
        var joueur = Joueur(n: "Alice")
        
        // Modification du score
        joueur.score = 100
        
        // Vérification
        XCTAssertEqual(joueur.score, 100, "Le score du joueur doit être modifiable et mis à jour correctement.")
    }
}

final class PartieTests: XCTestCase {

    func testInitialisationPartie() {
        // Création de joueurs
        let joueur1 = Joueur(n: "Alice")
        let joueur2 = Joueur(n: "Bob")

        // Initialisation d'une partie
        let partie = Partie(quiJoue: joueur1, joueurs: [joueur1, joueur2])

        // Vérifications
        XCTAssertEqual(partie.quiJoue.nom, "Alice", "Le joueur actif doit être celui passé en paramètre.")
        XCTAssertEqual(partie.nombreDeTourRestant, 16, "Le nombre de tours restants doit être initialisé à 16.")
        XCTAssertEqual(partie.joueurs.count, 2, "La partie doit contenir les deux joueurs.")
        XCTAssertEqual(partie.pioche.obtenirPioche().count, 2, "La taille de la pioche doit correspondre au nombre de joueurs.")
    }

    func testDescriptionPartie() {
        // Création d'une partie
        let joueur1 = Joueur(n: "Alice")
        let partie = Partie(quiJoue: joueur1, joueurs: [joueur1])

        // Vérification de la description
        let description = partie.description
        XCTAssertTrue(description.contains("Alice"), "La description doit inclure le nom du joueur actif.")
        XCTAssertTrue(description.contains("16"), "La description doit inclure le nombre de tours restants.")
        XCTAssertTrue(description.contains("pioche"), "La description doit inclure la phase de jeu actuelle.")
    }

    func testEnleverCarteJoueur() {
        // Initialisation des joueurs et de la partie
        var joueur1 = Joueur(n: "Alice")
        var joueur2 = Joueur(n: "Bob")
        joueur1.plateau.mettreAJourCarte(ligne: 0, colonne: 0, carte: Carte(v: 5))
        joueur2.plateau.mettreAJourCarte(ligne: 0, colonne: 0, carte: Carte(v: 10))

        var partie = Partie(quiJoue: joueur1, joueurs: [joueur1, joueur2])

        // Enlever une carte du plateau du joueur 0
        partie.enlever_carte_joueur(position: [0, 0], joueur: 0)

        // Vérifications
        XCTAssertEqual(partie.pioche.obtenirPioche()[0].valeur, 5, "La carte enlevée du plateau doit être ajoutée à la pioche.")
        XCTAssertEqual(partie.joueurs[0].plateau.obtenirJeu()[0][0].valeur, -2, "La carte à la position [0, 0] doit être marquée comme supprimée sur le plateau du joueur.")
    }

    func testModifierNombreDeTourRestant() {
        // Initialisation d'une partie
        let joueur1 = Joueur(n: "Alice")
        var partie = Partie(quiJoue: joueur1, joueurs: [joueur1])

        // Modifier le nombre de tours restants
        partie.modifierNombreDeTourRestant()

        // Vérifications
        XCTAssertEqual(partie.nombreDeTourRestant, 15, "Le nombre de tours restants doit être décrémenté.")
    }

    func testSavoirQuiJoue() {
        // Initialisation d'une partie
        let joueur1 = Joueur(n: "Alice")
        let partie = Partie(quiJoue: joueur1, joueurs: [joueur1])

        // Vérification du joueur actif
        XCTAssertEqual(partie.savoirQuiJoue().nom, "Alice", "La méthode doit retourner le joueur actif actuel.")
    }

    func testSavoirNombreDeTourRestant() {
        // Initialisation d'une partie
        let joueur1 = Joueur(n: "Alice")
        let partie = Partie(quiJoue: joueur1, joueurs: [joueur1])

        // Vérification du nombre de tours restants
        XCTAssertEqual(partie.savoirNombreDeTourRestant(), 16, "La méthode doit retourner le nombre de tours restants.")
    }

    func testDistribuer() {
        // Initialisation d'une partie
        let joueur1 = Joueur(n: "Alice")
        let partie = Partie(quiJoue: joueur1, joueurs: [joueur1])

        // Distribution des cartes
        let cartes = partie.distribuer()

        // Vérifications
        XCTAssertEqual(cartes.count, 100, "La méthode doit distribuer un paquet de 100 cartes.")
        XCTAssertEqual(Set(cartes.map { $0.valeur }).count, 10, "Le paquet doit contenir 10 valeurs uniques.")
    }
}

enum MockReadLine {
    static var mockResponses: [String] = []
    static func mockReadLine() -> String? {
        return mockResponses.isEmpty ? nil : mockResponses.removeFirst()
    }
}

// Redéfinir `readLine` pour les tests
func readLine() -> String? {
    return MockReadLine.mockReadLine()
}

final class PiocheTests: XCTestCase {
    
    func testEnleverCartePioche() {
        // Initialisation d'une pioche
        var pioche = Pioche(taille: 3)
        pioche.ajouter_carte_pioche(carte: Carte(v: 5))
        pioche.ajouter_carte_pioche(carte: Carte(v: 10))

        // Suppression d'une carte
        MockReadLine.mockResponses = ["0"] // Simule la saisie de la position 0
        let carteRetiree = pioche.enlever_carte_pioche(position: 0)

        // Vérifications
        XCTAssertEqual(carteRetiree.valeur, 5, "La carte retirée doit être celle de la première position.")
        XCTAssertEqual(pioche.obtenirPioche()[0].valeur, -1, "La première position doit être marquée comme vide après le retrait.")
    }

    func testAjouterCartePioche() {
        // Initialisation d'une pioche
        var pioche = Pioche(taille: 3)
        let carte = Carte(v: 10)

        // Ajout d'une carte
        pioche.ajouter_carte_pioche(carte: carte)

        // Vérifications
        XCTAssertEqual(pioche.obtenirPioche()[0].valeur, 10, "La carte doit être ajoutée à la première position disponible.")
    }

    func testAjouterCartePiochePleine() {
        // Initialisation d'une pioche pleine
        var pioche = Pioche(taille: 2)
        pioche.ajouter_carte_pioche(carte: Carte(v: 5))
        pioche.ajouter_carte_pioche(carte: Carte(v: 10))

        // Ajout d'une carte lorsque la pioche est pleine
        let carteSupplementaire = Carte(v: 15)
        pioche.ajouter_carte_pioche(carte: carteSupplementaire)

        // Vérifications
        XCTAssertEqual(pioche.obtenirPioche()[0].valeur, 5, "La première position ne doit pas être modifiée.")
        XCTAssertEqual(pioche.obtenirPioche()[1].valeur, 10, "La deuxième position ne doit pas être modifiée.")
    }
}
