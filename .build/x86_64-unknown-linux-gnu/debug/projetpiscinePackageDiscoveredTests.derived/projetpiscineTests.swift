import XCTest
@testable import projetpiscineTests

fileprivate extension CarteTests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    @MainActor
    static let __allTests__CarteTests = [
        ("testChangementDeVisibilite", testChangementDeVisibilite),
        ("testDescriptionAvecValeurMoinsUn", testDescriptionAvecValeurMoinsUn),
        ("testDescriptionQuandNonVisible", testDescriptionQuandNonVisible),
        ("testDescriptionQuandVisible", testDescriptionQuandVisible),
        ("testInitialisation", testInitialisation)
    ]
}

fileprivate extension JoueurTests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    @MainActor
    static let __allTests__JoueurTests = [
        ("testDescription", testDescription),
        ("testEgaliteJoueurs", testEgaliteJoueurs),
        ("testInitialisationJoueur", testInitialisationJoueur),
        ("testPousserCarte", testPousserCarte),
        ("testSelectionnerCarte", testSelectionnerCarte)
    ]
}

fileprivate extension PartieTests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    @MainActor
    static let __allTests__PartieTests = [
        ("testDistribuer", testDistribuer),
        ("testEnleverCarteJoueur", testEnleverCarteJoueur),
        ("testInitialisationPartie", testInitialisationPartie),
        ("testModifierNombreDeTourRestant", testModifierNombreDeTourRestant),
        ("testModifierPhaseDeJeu", testModifierPhaseDeJeu),
        ("testProchainJoueur", testProchainJoueur),
        ("testSavoirNombreDeTourRestant", testSavoirNombreDeTourRestant),
        ("testSavoirQuiJoue", testSavoirQuiJoue)
    ]
}

fileprivate extension PiocheTests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    @MainActor
    static let __allTests__PiocheTests = [
        ("testAjouterCartePioche", testAjouterCartePioche),
        ("testAjouterCartePiochePleine", testAjouterCartePiochePleine),
        ("testEnleverCartePioche", testEnleverCartePioche),
        ("testEnleverCartePositionInvalide", testEnleverCartePositionInvalide),
        ("testInitialisationPioche", testInitialisationPioche)
    ]
}

fileprivate extension PlateauTests {
    @available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
    @MainActor
    static let __allTests__PlateauTests = [
        ("testAnnuleValeur", testAnnuleValeur),
        ("testCalculScore", testCalculScore),
        ("testDescriptionPlateau", testDescriptionPlateau),
        ("testEnleverCarte", testEnleverCarte),
        ("testInitialisationPlateau", testInitialisationPlateau),
        ("testInitialiserJeu", testInitialiserJeu),
        ("testPossibleBougerLigne", testPossibleBougerLigne),
        ("testPousserCarteDroite", testPousserCarteDroite),
        ("testPousserCarteGauche", testPousserCarteGauche)
    ]
}
@available(*, deprecated, message: "Not actually deprecated. Marked as deprecated to allow inclusion of deprecated tests (which test deprecated functionality) without warnings")
@MainActor
func __projetpiscineTests__allTests() -> [XCTestCaseEntry] {
    return [
        testCase(CarteTests.__allTests__CarteTests),
        testCase(JoueurTests.__allTests__JoueurTests),
        testCase(PartieTests.__allTests__PartieTests),
        testCase(PiocheTests.__allTests__PiocheTests),
        testCase(PlateauTests.__allTests__PlateauTests)
    ]
}