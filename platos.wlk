class Plato{
  method calorias() = 3 * self.azucar() + 100
  method azucar()
}

class Entrada inherits Plato{
  override method azucar() = 0
  method esBonito() = true
}

class Principal inherits Plato{
  const cantidadAzucar
  const esBonito
  override method azucar() = cantidadAzucar
  method esBonito() = esBonito
}

class Postre inherits Plato{
  const cantidadColores
  override method azucar() = 120
  method esBonito() = cantidadColores>3
}