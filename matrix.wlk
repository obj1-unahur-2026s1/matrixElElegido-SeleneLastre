object neo {
  var energia = 100

  method saltar() {
    energia = energia *0.5 // o energia = energia /2
  }  
  method vitalidad() {
    return energia * 0.1 // o energia /10
  }
  method esElegido() {
    return true
  }
  method subirALaNave() {
    nave.subirA(self)
  }
  method BajarALaNave() {
    nave.bajarA(self)
  }
}
object morfeo {
  var vitalidad = 8  
  var estaCansado = false

  method esElegido() {
    return false
  }
  method saltar() {
    vitalidad = 0.max(vitalidad - 1) //utilizamos el max para establecer el minimo cuando salta que es 0
    //otra forma: (vitalidad - 1).max(0)
    estaCansado = not estaCansado // el signo de admiración significa not !
  }
  method vitalidad() {
    return vitalidad
  }
  method subirALaNave() {
    nave.subirA(self)
  }
  method BajarALaNave() {
    nave.bajarA(self)
  }
}
object trinity {
  method vitalidad() {
    return 0
  }
  method esElegido() {
    return false
  }
  method saltar() {
    //No hace nada Trinity cuando salta
  }
  method subirALaNave() {
    nave.subirA(self)
  }
  method BajarALaNave() {
    nave.bajarA(self)
  }
}

object nave {
  const property pasajeros = [neo,morfeo,trinity] 
  method subirA(unPasajero) {
    if(self.estaEnLaNave(unPasajero)){
        self.error("el pasajero ya está en la nave")

    }
    pasajeros.add(unPasajero)
  }
  
  method bajarA(unPasajero) {
    if(!self.estaEnLaNave(unPasajero)){
        self.error("el pasajero no está en la nave")

    }
    pasajeros.remove(unPasajero)
  }
  method estaEnLaNave(unPasajero) {
    return pasajeros.contains(unPasajero)
  }

  method ElDeMayorVitalidad() {
    return pasajeros.max({p => p.vitalidad()})
  }

  method elDeMenorVitalidad() {
    return pasajeros.min({p => p.vitalidad()})
  }

  method estaElElegido() {
    return pasajeros.any({p => p.esElegido()})
  }

  method cantidadPasajeros() {
    return pasajeros.size()
  }

  method chocar() {
    pasajeros.forEach({p => p.saltar()})
    pasajeros.forEach({p => self.bajarA(p)})
    //más facil pasajeros.clear()
  }

  method acelerar() {
    self.losQueNoSonElElegido().forEach({
        p => p.saltar()
    })
  }

  method losQueNoSonElElegido() {
    return pasajeros.filter({p => !p.esElegido()})
  }

  method estaEquilibrada() {
    return self.ElDeMayorVitalidad().vitalidad() <= self.elDeMenorVitalidad().vitalidad()*2
  }

  method pasajerosValiosos() {
    return pasajeros.filter({ p => p.vitalidad()> 5})
  }

  method hayAlgunoAlHorno() {
    return pasajeros.any({ p=> p.vitalidad() == 0 })
  }

  method todospuedenContraUnAgente() {
    return pasajeros.all({p => p.vitalidad() > 2 })
  }

  method vitalidadPromedio() {
    return pasajeros.average({p=> p.vitalidad()})
  }
  method cuantosTienenVitalidadPar() {
    return pasajeros.count({p=> p.vitalidad().even()}) 
  }

  method simulacroDeCombate() {
    pasajeros.forEach({ p => 
      3.times({ i => p.saltar() }) 
    })
  }

  method vitalidadesDePasajeros() {
    return pasajeros.map({p => p.vitalidad()})
  }

  method ordenarMenorAMayorVitalidad() {
    pasajeros.sortBy({p1,p2 => p1.vitalidad() < p2.vitalidad() })
  }

  method elegirParaLimpiarElBanio() {
    return pasajeros.anyOne()
  }

  method cantidadDeElegidos() {
    return pasajeros.count({ p => p.esElegido() })
  }

  method potenciaVital() {
    return pasajeros.fold(1, { acumulador, pasajero => 
        acumulador * pasajero.vitalidad() 
    })
  }
}
