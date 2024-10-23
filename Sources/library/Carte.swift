public struct Carte : PCarte {
    public var valeur: Int = -1
    public var EstVisible: Bool = false

    init(v :Int){
        self.valeur = v
        self.EstVisible = false
    }
    
}