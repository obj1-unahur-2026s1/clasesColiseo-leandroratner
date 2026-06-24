/**
 * GUÍA VISUAL Y PRÁCTICA DE COLECCIONES Y CLOSURES (Formato .wlk)
 * Organizado de arriba hacia abajo por categoría y tipo de uso.
 */
object macheteColecciones {

	// =========================================================================
	// 1. MÉTODOS GENERALES DE CONSULTA (No modifican la colección original)
	// =========================================================================

	method consultasGenerales(c, unObjeto, unaCondicion, unTransformer) {
		
		// Saber el tamaño o cantidad de elementos 
		// Devuelve: Un número entero 
		c.size() 
		
		// Saber si la colección está vacía [cite: 69]
		// Devuelve: true si no tiene elementos, false si tiene
		c.isEmpty() 
		
		// Verificar si un elemento específico está incluido 
		// Devuelve: Un booleano (true/false) 
		c.contains(unObjeto) 
		
		// Transformar la colección actual en una Lista 
		// Devuelve: Una Lista con los mismos elementos (elimina el tipo conjunto) 
		c.asList() 
		
		// Transformar la colección actual en un Conjunto 
		// Devuelve: Un Conjunto (si había elementos duplicados en la lista, los elimina) 
		c.asSet() 
		
		// Evaluar si AL MENOS UN elemento cumple la condición 
		// Devuelve: true si encuentra uno que cumpla, de lo contrario false 
		// Ejemplo interno: c.any({ elemento => elemento.esValido() })
		c.any(unaCondicion) 
		
		// Evaluar si ABSOLUTAMENTE TODOS los elementos cumplen la condición 
		// Devuelve: true si todos cumplen (o si está vacía), false si uno falla 
		c.all(unaCondicion) 
		
		// Buscar el PRIMER elemento que cumpla la condición [cite: 190]
		// Devuelve: El objeto encontrado. ¡Atención! Lanza error si nadie cumple 
		c.find(unaCondicion) 
		
		// Buscar con un objeto de repuesto seguro por si no encuentra nada 
		// Devuelve: El objeto encontrado, o "unObjeto" si nadie cumplió la condición 
		c.findOrDefault(unaCondicion, unObjeto) 
		
		// Buscar con un bloque de código alternativo (para cálculos complejos diferidos) 
		// Devuelve: El objeto encontrado o el resultado de ejecutar el closure de falla 
		// Ejemplo: c.findOrElse({ x => x() > 10 }, { => unObjeto.calcularPorDefecto() })
		c.findOrElse(unaCondicion, { => unObjeto }) 
		
		// Filtrar y quedarse con un subgrupo de elementos 
		// Devuelve: Una NUEVA colección con los elementos que dieron true a la condición 
		c.filter(unaCondicion) 
		
		// Transformar cada elemento en otra cosa (Proyección de datos) 
		// Devuelve: Una NUEVA colección con los resultados devueltos por el bloque 
		// Ejemplo: c.map({ ave => ave.energia() }) -> Devuelve lista/conjunto de números
		c.map(unTransformer) 
		
		// Sumar los elementos directamente (deben entender el mensaje +) 
		// Devuelve: El resultado de la sumatoria (usualmente un número) 
		c.sum() 
		
		// Transformar los elementos a números y luego sumarlos
		// Devuelve: El total numérico 
		// Ejemplo: c.sum({ x => x.longitud() })
		c.sum(unTransformer) 
		
		// Obtener el mínimo o el máximo (los objetos deben ser comparables) 
		// Devuelve: El elemento extremo de la colección 
		c.min()
		c.max() 
		
		// Buscar el mínimo o máximo según el resultado de una transformación 
		// Devuelve: El objeto original que arrojó el menor o mayor valor transformado 
		c.min(unTransformer)
		c.max(unTransformer) 
		
		// Obtener un elemento cualquiera sin un criterio de orden 
		// Devuelve: Un objeto de la colección de forma aleatoria/conveniencia 
		c.anyOne() 
		
		// Contar cuántos elementos cumplen con un requisito 
		// Devuelve: Un número entero 
		c.count(unaCondicion) 
		
		// Contar la cantidad exacta de veces que se repite un objeto idéntico 
		// Devuelve: Un número entero (en Conjuntos siempre da 0 o 1) 
		c.occurrencesOf(unObjeto) 
		
		// Aplanar una colección de colecciones internas 
		// Devuelve: Una única colección lineal con todos los elementos de adentro 
		// Ejemplo: [[1,2], [3,4]].flatten() -> [1,2,3,4]
		c.flatten() 
		
		// Reducción avanzada paso a paso usando un acumulador intermedio 
		// Devuelve: El valor acumulado final tras procesar recursivamente toda la lista 
		// Ejemplo: [1,2,3].fold(0, { acum, item => acum + item }) 
		c.fold(0, { acum, item => acum + item })
	}

	// =========================================================================
	// 2. MÉTODOS EXCLUSIVOS PARA LISTAS (Basados en posiciones e índices)
	// =========================================================================

	method consultasSoloParaListas(lst, posicion, n) {
		
		// Acceder a un casillero específico (la primera posición es la 0) 
		// Devuelve: El objeto en ese índice exacto 
		lst.get(posicion) 
		
		// Accesos rápidos y limpios a las puntas de la lista 
		// Devuelve: El primer o el último objeto respectivamente 
		lst.first()
		lst.last() 
		
		// Recortar una sección intermedia [cite: 330]
		// Devuelve: Una NUEVA lista desde posicionInicial (inc) hasta posicionFinal (exc) 
		lst.subList(posicion, posicion + 2) 
		
		// Quedarse únicamente con los primeros 'n' elementos 
		// Devuelve: Una NUEVA lista con la cabecera truncada 
		lst.take(n) 
		
		// Descartar los primeros 'n' elementos y conservar el resto 
		// Devuelve: Una NUEVA lista con el remanente 
		lst.drop(n) 
		
		// Invertir por completo el orden cronológico de los elementos 
		// Devuelve: Una NUEVA lista dada vuelta 
		lst.reverse() 
	}

	// =========================================================================
	// 3. MÉTODOS EXCLUSIVOS PARA CONJUNTOS (Operaciones matemáticas) 
	// =========================================================================

	method consultasSoloParaConjuntos(conj, otroConj) {
		
		// Unión: Junta los elementos de ambos conjuntos sin duplicar nada 
		// Devuelve: Un NUEVO conjunto unificado 
		conj.union(otroConj) 
		
		// Intersección: Se queda solo con los elementos en común 
		// Devuelve: Un NUEVO conjunto con las coincidencias exactas 
		conj.intersection(otroConj) 
		
		// Diferencia: Al conjunto original le resta los elementos que tiene el otro 
		// Devuelve: Un NUEVO conjunto con lo que quedó exclusivamente en el primero 
		conj.difference(otroConj) 
	}

	// =========================================================================
	// 4. ÓRDENES / MÉTODOS CON EFECTO (Modifican la colección original) 
	// =========================================================================

	method ordenesConEfecto(c, lst, unObjeto, otraColeccion, unComparador) {
		
		// Agregar un objeto al final de la lista o dentro del conjunto 
		// Efecto: Incrementa el tamaño y guarda la referencia 
		c.add(unObjeto) 
		
		// Agregar un lote masivo de elementos en una sola línea 
		// Efecto: Incorpora todos los elementos de "otraColeccion" a "c" 
		c.addAll(otraColeccion) 
		
		// Quitar un objeto específico de la estructura 
		// Efecto: Elimina la referencia. Reacomoda índices si es una lista 
		c.remove(unObjeto) 
		
		// Eliminar un lote masivo de objetos en paralelo 
		// Efecto: Remueve todos los elementos coincidentes 
		c.removeAll(otraColeccion) 
		
		// Resetear la colección por completo 
		// Efecto: Limpia la estructura dejándola vacía de inmediato 
		c.clear() 
		
		// Iterador masivo: Ejecuta código con efecto sobre cada elemento 
		// Efecto: Ninguno sobre la colección, pero altera el estado interno de sus objetos 
		// Ejemplo: c.forEach({ ave => ave.comer(10) }) 
		c.forEach({ elemento => elemento.hacerAccionConEfecto() }) 
		
		// ORDEN EXCLUSIVA DE LISTAS: Reordenar los elementos según criterio 
		// Efecto: Modifica la posición física de los elementos in-place 
		// Ejemplo: lst.sortBy({ a, b => a.letras() < b.letras() }) 
		lst.sortBy(unComparador) 
	}
}

/*object inta {
  const parcelas = []

  method promedioDePlantasPorParcela(){
    return parcelas.sum({p=>p.plantas().size()}) / parcelas.size()
  }

  method parcelasConMasDe4Plantas(){
    return parcelas.filter({p=>p.plantas().size() > 4})
  }  
  method laDeMayorPorcentaje(){
    return self.parcelasConMasDe4Plantas().max({p=>self.porcentajeDeBienAsociadas(p)})
  }
  method porcentajeDeBienAsociadas(unaParcela) {
    return (self.totalPlantas(unaParcela) / unaParcela.cantidadDeBienAsociadas(self)) * 100
  }
  method totalPlantas(unaParcela){
    return unaParcela.plantas().size()
  }
  method cantidadDeBienAsociadas(unaParcela) {
    return unaParcela.plantas().count({planta => unaParcela.seAsociaBien(planta)})
  }
}

describe "Tests etapa 1" {

  const sanMartin = new Universidad(provinciaAlojada="Bs As", honorariosRecomendados=3500, donaciones=0)
  const rosario = new Universidad(provinciaAlojada ="Sta Fe", honorariosRecomendados=2800, donaciones=0)
  const corrientes = new Universidad(provinciaAlojada ="Corrientes", honorariosRecomendados=4200, donaciones=0)
  const hurlingham = new Universidad(provinciaAlojada ="Bs As", honorariosRecomendados=8800, donaciones=0)
  const juana = new ProfesionalVinculado(universidadDondeEstudio=rosario)
  const melina = new ProfesionalAsociado(universidadDondeEstudio=corrientes)
  const rocio = new ProfesionalLibre(universidadDondeEstudio=hurlingham, honorarios=5000, provinciasDondePuedeTrabajar=["Sta Fe", "Cordoba", "Bs As"])
  const luciana = new ProfesionalLibre(universidadDondeEstudio=rosario, honorarios=3200, provinciasDondePuedeTrabajar=["Sta Fe", "Entre Rios"])
  const empresa1 = new Empresa(honorarioDeReferencia = 3500)
  
  method initialize(){
    empresa1.agregarVariosProfesionales([juana, melina, rocio, luciana])
  }
  test "2 de sus profesionales estudiaron en Rosario" {
  assert.equals(2, empresa1.cantidadProfesionalesQueEstudiaronEn(rosario))
  }

  method profesionalPocoAtractivo(unProfesional){
    return unProfesional.provinciasDondePuedeTrabajar().all({ unaProvincia => 
            self.hayOtroProfMejor(unaProvincia, unProfesional)})
  }

  method hayOtroProfMejor(unaProvincia, elProfesionalOriginal){
    return profesionales.any({ p =>
        p != elProfesionalOriginal
    and p.honorarios() < elProfesionalOriginal.honorarios() 
    and p.provinciasDondePuedeTrabajar().contains(unaProvincia)
    })
  } 

  */

