import cocineros.*

class Torneo{
  const participantes = []
  const catadores = []
  method agregarParticipante(participante) {
    participantes.add(participante)
  }
  method ganador() =
    if(participantes.size()==0) throw new Exception(message="No hay participantes en el torneo")
    else self.obtenerGanador()
  method obtenerGanador() = participantes.max{participante => self.puntajeCatadores(participante)}.nombre()
  method puntajeCatadores(participante) = catadores.sum{catador=>self.puntajeCatador(catador,participante)}
  method puntajeCatador(catador,participante) = catador.catar(participante.cocinar())
}

const chef = new Cocinero(especialidad = new Chef(caloriasPreferidas=200),nombre="felipe")
const pastelero = new Cocinero(especialidad=new Pastelero(dulzorDeseado=400),nombre="pedro")
const chefRaro = new Cocinero(especialidad=new SousChef(caloriasPreferidas=100),nombre="alvaro")
const torneo = new Torneo(catadores=[chef,pastelero,chefRaro])

