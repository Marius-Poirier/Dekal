//type qui gère la carte, stocke sa valeur et son état
public struct Carte : PCarte,CustomStringConvertible {
    public var valeur: Int = -1
    public var EstVisible: Bool = false


    public var description: String {
        if valeur == -1{//Si la carte est vide  
            return "."
        }
        var signe: String
        if EstVisible{ //Si la carte est visible 
            signe = "O"
        }
        else{signe = "X"}//Si la carte est cache 
        return "\(valeur),\(signe)"
    }
    
    init(v :Int){
        self.valeur = v
        self.EstVisible = false
    }
}