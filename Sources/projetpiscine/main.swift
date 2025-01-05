import Foundation
import library  // Importer le module library

func initialiser_partie(nb_joueurs:Int, noms_joueurs:[String]) -> (Partie,[Joueur],[Carte])
{
    var joueurs: [Joueur] = []
    assert( noms_joueurs.count == nb_joueurs, "Erreur : le nombre de joueurs et la taille de la liste des noms ne correspondent pas.")
    for i: Int in 0..<nb_joueurs{
        joueurs.append(Joueur(n: noms_joueurs[i]))
    }
    var game: Partie = Partie(quiJoue:joueurs[0],joueurs :joueurs)
    var paquet: [Carte] = game.distribuer()
    for j: Int in 0..<nb_joueurs{
        joueurs[j].plateau.inititaliser_jeu(paquet: &paquet)
    }
    return (game,joueurs,paquet)
}

var partie: Partie
var joueurs: [Joueur]
var paquet: [Carte]

(partie, joueurs, paquet) = initialiser_partie(nb_joueurs: 3, noms_joueurs: ["Marius", "Clem", "Marilou"])

print(joueurs)
print("##################################################################################################")
print(paquet)
print("##################################################################################################")
print(partie)
print("##################################################################################################")
