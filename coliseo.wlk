class ArmaDeFilo {
    const filo // nro entre 0 y 1
    var longitud // medido en cm
    var valorDeAtaque
    var armaActual

    method valorDeAtaque(){
        valorDeAtaque = filo * longitud
    }
    method cambiarArma(unArma){
        armaActual = unArma
    }
}

class ArmasContundentes {

    var armaActual 
    var valorDeAtaque

    method pesoDelArma()

    method valorDeAtaque(){
        valorDeAtaque = self.pesoDelArma()
    }

}

class Casco {
    method puntosDeArmadura(unGladiador) = 10
}

class Escudo {
    method puntosDeArmadura(unGladiador) = 5 + unGladiador.destreza()* 1.1
}

class Grupo {
    var nombre
    var cantidadDePeleas 
    
    const miembros = []

    method agregarGladiador(unGladiador){
        miembros.add(unGladiador)
    }
    method quitarGladiador(unGladiador){
        miembros.remove(unGladiador)
    }

    method combatir(unGrupo, otroGrupo){
        self.rounds().forEach({round =>
        self.ejecutarRound(self.campeonElegido(), otroGrupo.campeonElegido())})
        self.sumarPelea()
        otroGrupo.sumarPelea()
    }
    method ejecutarRound(campeonPropio, campeonRival){
        campeonPropio.atacar(campeonRival)
        campeonRival.atacar(campeonPropio)
    }
    method sumarPelea() {
      cantidadDePeleas = cantidadDePeleas + 1
    }
    method rounds(){
        return [1,2,3]
    }

    method campeonElegido(){
        return self.campeonesPosibles().max({g=>g.poderDeAtaque()})
    }
    method campeonesPosibles(){
        return miembros.filter({g=>g.vida() > 0})
    }
}



