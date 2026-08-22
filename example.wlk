object rolando {
  var vida = 100
  var escudo = escudont

  method vida() = vida // getter

  method escudo(unEscudo) {
    escudo = unEscudo
  }

  method correr(km) {
    self.modificarVida(-(km * 0.001))
  }

  method recibirDanio(unidades) {
    const nuevoDanio = escudo.calcularDanio(unidades)
    self.modificarVida(-nuevoDanio)
  }

  method descansar(horas) {
    self.modificarVida(horas * 10)
  }

  method modificarVida(valor) {
    vida = (vida + valor).max(0).min(100)
  }
}

object escudoMadera {

  method calcularDanio(unidades) {
    return unidades * 0.5
  }

}

object escudont {

  method calcularDanio(unidades) = unidades

}