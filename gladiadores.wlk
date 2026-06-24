import coliseo.*

class Gladiador {

    var vida = 100

    method atacar(unGladiador, unArma)
    method defensa(unaArmadura)
    method vida() = vida

}

class Mirmillon inherits Gladiador {

    
    var escudo
    var armadura
    var fuerza

    override method defensa(unaArmadura){
        unaArmadura.puntosDeArmadura(self) + self.destraza()
    }
    method destraza() = 15
    method cambiarArmadura(unaArmadura){
        armadura = unaArmadura
    }
    method fuerza() = fuerza

    override method atacar(unGladiador, unArma){
        self.fuerza() + unArma.valorDeAtaque() - unGladiador.defensa(unaArmadura)
    }
}

class Dimachaerus inherits Gladiador {
    const armasActuales = []
    var destreza
    
    override method defensa(unaArmadura){
      return  destreza / 2
    }
    method fuerza() = 10

        override method atacar(unGladiador, unArma){
        self.fuerza() + armasActuales.sum({a=>a.valorDeAtaque()})- unGladiador.defensa(unaArmadura)
        self.aumentarDestreza()
        
    }
    method aumentarDestreza(){
        destreza = destreza + 1
    }

}