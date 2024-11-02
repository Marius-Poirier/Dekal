    import Foundation

    let j1: Joueur = Joueur()
    let j2: Joueur = Joueur()

    let test: Partie = Partie(quiJoue:j1,joueurs :[j1,j2])
    var paquet: [Carte] = test.distribuer()
    print(paquet)

    //On cree la pioche
    var pioche : Pioche = Pioche(pioche:[nil,nil])

    //On cree les plateaux de cartes des joueurs 
    var plateauJ1: Plateau = Plateau(jeu:test.CreeLesJeux(Cartes:&paquet),position_carte_vide:[-1,-1],pioche : pioche)
    var plateauJ2: Plateau = Plateau(jeu:test.CreeLesJeux(Cartes:&paquet),position_carte_vide:[-1,-1],pioche : pioche)

    
    while test.nombreDeTourRestant>0{
        //On affiche l'etat du jeu
        print("pioche")
        afficherPioche(piocheJeu:pioche)
        print("\n")
        print("J1:")
        afficherCartesJoueur(jeuJoueur:plateauJ1.jeu)
        print("\n")
        print("J2:")
        afficherCartesJoueur(jeuJoueur:plateauJ2.jeu)

        //On ajoute des cartes a la pioche
        print("\n")
        print("tour J1")
        JoueurAjouteCartePioche(jeuJoueur:&plateauJ1,piocheJeu:&pioche)     
        print("\n")
        print("tour J2")   
        JoueurAjouteCartePioche(jeuJoueur:&plateauJ2,piocheJeu:&pioche) 

        //On decale une carte
        print("\n")
        print("tour J1")
        JoueurDecaleCarte(jeuJoueur:&plateauJ1,piocheJeu:&pioche)     
        print("\n")
        print("tour J2")   
        JoueurDecaleCarte(jeuJoueur:&plateauJ2,piocheJeu:&pioche) 

        
    }   

    //Ajout focntion fin de partie

    
