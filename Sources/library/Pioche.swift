public struct Pioche : PPioche{
    var pioche : [Carte?] = []
    
    public mutating func enlever_carte_pioche(position: Int){
        if position < pioche.count{
            pioche[position]=nil
        }else{
            print("Erreur l'emplacement choisit n'est pas valable")
        }
    }

    public mutating func ajouter_carte_pioche(carte: Carte){
        var i : Int = 0
        while i<pioche.count && pioche[i] != nil{
            i+=1
        }
        if i<pioche.count{
            pioche[i]=carte
        }
    }

}
