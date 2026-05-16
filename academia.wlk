import magos.*
object academiaArcana {
    var resistencia = 400
    var durabilidad = 600
    const equipo = []
    const candidatos = []

    method resistencia(){
        return resistencia
    }
    method durabilidad(){
        return durabilidad
    }
    method escudoMagico(unaResistencia, unaDurabilidad) {
        resistencia = resistencia + unaResistencia
        durabilidad = 1000.min(durabilidad + unaDurabilidad)
    }
    method listaCandidatos(){
        return candidatos
    }
    method listaEquipo(){
        return equipo
    }
    method evaluacion(unMago){
        if (self.evaluacionSuperada(unMago)){
             self.agregarAlEquipo(unMago)
        }
        else{
            self.agregarCandidato(unMago)
        }
    }
    method evaluacionSuperada(unMago){
        return unMago.energiaMagica() > 40 && unMago.poder() >= 30
    }
    
    method agregarCandidato(unMago){
         candidatos.add(unMago)
    }
    method agregarAlEquipo(unMago) {
        equipo.add(unMago)
    }
    method entrenarCandidatos(){
        candidatos.forEach({c => c.entrenar()})
    }

    method poderTotal(){
        return equipo.sum({m => m.poder()})
    }

    method condicionesOptimas(){
        return equipo.all({m => m.energiaMagica() > 45})
    }

    method deltaEnergia(){
        return self.masPoderoso().energiaMagica() - self.masDebil().energiaMagica()
    }

    method masPoderoso(){
        return equipo.max({m => m.energiaMagica()})
    }

    method masDebil(){
        return equipo.min({m => m.energiaMagica()})
    }

    method poderes(){
        return equipo.filter({m => m.energiaMagica() > 90})
    }
}