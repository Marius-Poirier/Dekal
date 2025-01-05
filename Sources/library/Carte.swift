public struct Carte : PCarte,CustomStringConvertible {
    public var valeur: Int = -1
    public var EstVisible: Bool = false

    public var description: String {
        var signe: String
        if EstVisible{
            signe = "O"
        }
        else{signe = "X"}
        return "\(valeur),\(signe)"
    }
    
    init(v :Int){
        self.valeur = v
        self.EstVisible = false
    }
    
}