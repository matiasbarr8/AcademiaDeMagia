import academia.*
object selene {
    var energia = 35
    var poder = 60
    var luzLunar = false

    method energiaMagica() {
        return energia
    }
    method poder() {
        return poder
    }
    method entrenar(){
        if(luzLunar){ 
            poder = poder * 2
        }
        else{
            energia = energia + 25
        }
    }

    method activarPotencia(){
        luzLunar = true
    }
    method desactivarPotencia(){
        luzLunar = false
    }
}
object balthazar {
    var horasEntrenadas = 450
    var hechizosDañinos = 0

    method poder() {
        return 35 - (hechizosDañinos * 3)
    }

    method energiaMagica() {  // poderMagico
        return horasEntrenadas / 10
    }

    method entrenar() {
        horasEntrenadas = horasEntrenadas + 100
        hechizosDañinos = hechizosDañinos + 1
    }

    method horasEntrenadas() {
        return horasEntrenadas
    }

    method hechizosDañinos() {
        return hechizosDañinos
    }
}
object iris {
    var sanacion = 2

    method energiaMagica() {
        return 80
    }

    method poder() {
        return 35
    }

    method entrenar() {
        sanacion = sanacion + 1
    }
    method sanacion(){
        return sanacion
    }
    method usarPoderDeSanacion() {
        if(self.sanacion() % 2 != 0){
            academiaArcana.escudoMagico(150, 100)
        }
        else{
            academiaArcana.escudoMagico(80, 60 * self.sanacion())
        }
    }

}
object aldric {
    var entrenamientos = 0
    var baston = bastonDeHielo
    var habilidadConBastones = 30

    method energiaMagica() {
      return 65 + (20 * entrenamientos)
    }

    method poder() {
        return habilidadConBastones / 2
    }

    method cantidadDeEntrenamientos() {
        return entrenamientos
    }

    method cambiarBaston(nuevoBaston) {
        baston = nuevoBaston
        habilidadConBastones = habilidadConBastones + baston.habilidad()
    }

    method bastonEnUso() {
        return baston
    }

    method entrenar() {
        habilidadConBastones = habilidadConBastones + baston.habilidad()
        entrenamientos = entrenamientos + 1
    }
}
object bastonDeHielo {
    method habilidad() {
        return 40
    }
}
object bastonDeFuego {
    method habilidad() {
        return 60
    }
}