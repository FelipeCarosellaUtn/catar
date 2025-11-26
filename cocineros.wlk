import platos.*
import torneo


class Cocinero{
  var especialidad
  const nombre
  method nombre() =nombre
  method catar(plato) = especialidad.catar(plato)
  method especialidad(nuevoEspecialidad){
    especialidad=nuevoEspecialidad
  }
  method cocinar() = especialidad.crearPlato()
  method inscribir(torneo) {
    torneo.agregarParticipante(self)
  }
}

class Pastelero{
  const dulzorDeseado
  method catar(plato) = (5*plato.azucar()/dulzorDeseado).min(10)
  method crearPlato() = new Postre(cantidadColores=dulzorDeseado/50)
}

class Chef{
  const caloriasPreferidas
  method catar(plato) = if(self.cumpleExpectativasChef(plato)) 10 else self.puntajeAlNoCumplirExpectativar(plato)
  method puntajeAlNoCumplirExpectativar(plato) = 0
  method cumpleExpectativasChef(plato) = plato.esBonito() and plato.calorias()<=caloriasPreferidas
  method crearPlato() = new Principal(esBonito=true, cantidadAzucar=caloriasPreferidas)
}

class SousChef inherits Chef{
  override method puntajeAlNoCumplirExpectativar(plato) = (plato.calorias()/100).min(6)
  override method crearPlato() = new Entrada()
}