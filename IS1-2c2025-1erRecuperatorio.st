!classDefinition: #CentroDeDespacho category: 'IS1-2c2025-1erRecuperatorio'!
Object subclass: #CentroDeDespacho
	instanceVariableNames: 'deposito generadorDeProbabilidad'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'IS1-2c2025-1erRecuperatorio'!

!CentroDeDespacho methodsFor: 'validacion' stamp: 'MC 12/5/2025 19:38:06'!
validaTrailerVacio: unTrailer

	(unTrailer isEmpty) ifTrue: [self error: CentroDeDespacho errorTrailerVacio]. ! !


!CentroDeDespacho methodsFor: 'accion - recargar' stamp: 'MC 12/5/2025 21:29:19'!
recargarRobot: unRobot conProbabilidad: unaProbabilidad

	(unaProbabilidad > 0.5 and: [unaProbabilidad <= 1]) ifTrue: [unRobot recargarHasta100]. ! !


!CentroDeDespacho methodsFor: 'despacho' stamp: 'MC 12/5/2025 21:28:34'!
despachar: unTrailer delRobot: unRobot 

	self validaTrailerVacio: unTrailer. 
	deposito addAll: (unTrailer despacharPaquetes). 
	self recargarRobot: unRobot conProbabilidad: (generadorDeProbabilidad obtenerProbabilidad). ! !


!CentroDeDespacho methodsFor: 'initialization' stamp: 'MC 12/5/2025 21:20:20'!
initializeConProbabilidadDeRecarga: unGeneradorDeProbabilidad 

	generadorDeProbabilidad := unGeneradorDeProbabilidad.
	deposito := Bag new. ! !


!CentroDeDespacho methodsFor: 'accion - acceso' stamp: 'MC 12/5/2025 19:01:55'!
tienePaqueteDespachado: unPaquete

	^deposito includes: unPaquete. ! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'CentroDeDespacho class' category: 'IS1-2c2025-1erRecuperatorio'!
CentroDeDespacho class
	instanceVariableNames: ''!

!CentroDeDespacho class methodsFor: 'error' stamp: 'MC 12/5/2025 19:36:35'!
errorTrailerVacio

	^'No se puede despachar un trailer vacío'! !


!CentroDeDespacho class methodsFor: 'instance creation' stamp: 'MC 12/5/2025 21:19:45'!
conProbabilidadDeRecarga: unGeneradorDeProbabilidad 

	^self new initializeConProbabilidadDeRecarga: unGeneradorDeProbabilidad ! !


!classDefinition: #EstadoRobot category: 'IS1-2c2025-1erRecuperatorio'!
Object subclass: #EstadoRobot
	instanceVariableNames: 'robot'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'IS1-2c2025-1erRecuperatorio'!

!EstadoRobot methodsFor: 'initialization' stamp: 'MC 12/5/2025 18:34:47'!
initializeWithRobot: unRobot

	robot := unRobot. ! !


!EstadoRobot methodsFor: 'validacion' stamp: 'MC 12/5/2025 18:41:23'!
robotIntentaRecolectarUnPaquete: unPaquete

	self subclassResponsibility. ! !

!EstadoRobot methodsFor: 'validacion' stamp: 'MC 12/5/2025 19:14:57'!
robotoIntentaDespacharAUnCentro: unCentroDeDespacho

	self subclassResponsibility! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'EstadoRobot class' category: 'IS1-2c2025-1erRecuperatorio'!
EstadoRobot class
	instanceVariableNames: ''!

!EstadoRobot class methodsFor: 'instance creation' stamp: 'MC 12/5/2025 18:34:21'!
conRobot: unRobot

	^self new initializeWithRobot: unRobot. ! !


!classDefinition: #EstadoFallaDeSensores category: 'IS1-2c2025-1erRecuperatorio'!
EstadoRobot subclass: #EstadoFallaDeSensores
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'IS1-2c2025-1erRecuperatorio'!

!EstadoFallaDeSensores methodsFor: 'validacion' stamp: 'MC 12/5/2025 19:13:22'!
robotIntentaRecolectarUnPaquete: unPaquete

	^robot enEstadoFallaDeSensoresRecolecta: unPaquete.! !

!EstadoFallaDeSensores methodsFor: 'validacion' stamp: 'MC 12/5/2025 19:15:41'!
robotoIntentaDespacharAUnCentro: unCentroDeDespacho

	^robot enEstadoFallaDeSensoresDespachaAlCentro: unCentroDeDespacho. ! !


!classDefinition: #EstadoFallaMecanica category: 'IS1-2c2025-1erRecuperatorio'!
EstadoRobot subclass: #EstadoFallaMecanica
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'IS1-2c2025-1erRecuperatorio'!

!EstadoFallaMecanica methodsFor: 'validacion' stamp: 'MC 12/5/2025 19:13:51'!
robotIntentaRecolectarUnPaquete: unPaquete

	^robot enEstadoFallaMecanicaRecolecta: unPaquete.! !

!EstadoFallaMecanica methodsFor: 'validacion' stamp: 'MC 12/5/2025 19:16:01'!
robotoIntentaDespacharAUnCentro: unCentroDeDespacho

	^robot enEstadoFallaMecanicaDespachaAlCentro: unCentroDeDespacho. ! !


!classDefinition: #EstadoFueraDeServicio category: 'IS1-2c2025-1erRecuperatorio'!
EstadoRobot subclass: #EstadoFueraDeServicio
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'IS1-2c2025-1erRecuperatorio'!

!EstadoFueraDeServicio methodsFor: 'validation' stamp: 'MC 12/5/2025 18:40:11'!
robotIntentaRecolectarUnPaquete: unPaquete

	^robot enEstadoFueraDeServicioRecolecta: unPaquete. ! !


!EstadoFueraDeServicio methodsFor: 'validacion' stamp: 'MC 12/5/2025 19:16:55'!
robotoIntentaDespacharAUnCentro: unCentroDeDespacho

	^robot enEstadoFueraDeServicioDespachaAlCentro: unCentroDeDespacho. ! !


!classDefinition: #EstadoFuncionamientoNormal category: 'IS1-2c2025-1erRecuperatorio'!
EstadoRobot subclass: #EstadoFuncionamientoNormal
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'IS1-2c2025-1erRecuperatorio'!

!EstadoFuncionamientoNormal methodsFor: 'validacion' stamp: 'MC 12/5/2025 18:38:25'!
robotIntentaRecolectarUnPaquete: unPaquete

	^robot enEstadoFuncionamientoNormalRecolecta: unPaquete. ! !

!EstadoFuncionamientoNormal methodsFor: 'validacion' stamp: 'MC 12/5/2025 19:16:40'!
robotoIntentaDespacharAUnCentro: unCentroDeDespacho

	^robot enEstadoFuncionameintoNormalDespachaAlCentro: unCentroDeDespacho.  ! !


!classDefinition: #GeneradorProbabilidad category: 'IS1-2c2025-1erRecuperatorio'!
Object subclass: #GeneradorProbabilidad
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'IS1-2c2025-1erRecuperatorio'!

!GeneradorProbabilidad methodsFor: 'probabilidad' stamp: 'MC 12/5/2025 21:43:29'!
obtenerProbabilidad

	self subclassResponsibility.! !


!classDefinition: #ProbabilidadReal category: 'IS1-2c2025-1erRecuperatorio'!
GeneradorProbabilidad subclass: #ProbabilidadReal
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'IS1-2c2025-1erRecuperatorio'!

!ProbabilidadReal methodsFor: 'probabilidad' stamp: 'MC 12/5/2025 21:43:08'!
obtenerProbabilidad

	^Random next. ! !


!classDefinition: #ProbabilidadStub category: 'IS1-2c2025-1erRecuperatorio'!
GeneradorProbabilidad subclass: #ProbabilidadStub
	instanceVariableNames: 'probabilidad'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'IS1-2c2025-1erRecuperatorio'!

!ProbabilidadStub methodsFor: 'probabilidad' stamp: 'MC 12/5/2025 21:22:55'!
obtenerProbabilidad
	
	^1. ! !


!classDefinition: #Paquete category: 'IS1-2c2025-1erRecuperatorio'!
Object subclass: #Paquete
	instanceVariableNames: 'pesoPaquete alturaPaquete'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'IS1-2c2025-1erRecuperatorio'!

!Paquete methodsFor: 'evento - acceso' stamp: 'MC 12/5/2025 19:57:31'!
altura

	^pesoPaquete copy. ! !

!Paquete methodsFor: 'evento - acceso' stamp: 'MC 12/5/2025 21:51:53'!
alturaParaValidarAlturaMaxima

	self subclassResponsibility. ! !

!Paquete methodsFor: 'evento - acceso' stamp: 'MC 12/5/2025 19:57:45'!
peso 

	^pesoPaquete copy. ! !


!Paquete methodsFor: 'initialization' stamp: 'MC 12/5/2025 20:10:32'!
initializeWithPeso: elPesoDelPaquete yAltura: laAlturaDelPaquete

	pesoPaquete := elPesoDelPaquete.
	alturaPaquete := laAlturaDelPaquete. ! !


!Paquete methodsFor: 'volumen' stamp: 'MC 12/5/2025 20:20:03'!
volumen

	^pesoPaquete * alturaPaquete! !


!Paquete methodsFor: 'accion - bateriaGastada' stamp: 'MC 12/5/2025 21:50:53'!
actualizarBateriaGastadaEnEstadoFallaDeSensoresRecolectadoPor: unRobot

	self subclassResponsibility. ! !

!Paquete methodsFor: 'accion - bateriaGastada' stamp: 'MC 12/5/2025 21:51:15'!
actualizarBateriaGastadaEnEstadoFallaMecanicaRecolectadoPor: unRobot

	self subclassResponsibility. ! !

!Paquete methodsFor: 'accion - bateriaGastada' stamp: 'MC 12/5/2025 21:51:30'!
actualizarBateriaGastadaEnEstadoFuncionamientoNormalRecolectadoPor: unRobot

	self subclassResponsibility. ! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Paquete class' category: 'IS1-2c2025-1erRecuperatorio'!
Paquete class
	instanceVariableNames: ''!

!Paquete class methodsFor: 'instance creation' stamp: 'MC 12/5/2025 20:00:15'!
dePeso: elPesoDelPaquete yAltura: laAlturaDelPaquete 

	^self new initializeWithPeso: elPesoDelPaquete yAltura: laAlturaDelPaquete. ! !


!classDefinition: #Bolsa category: 'IS1-2c2025-1erRecuperatorio'!
Paquete subclass: #Bolsa
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'IS1-2c2025-1erRecuperatorio'!


!Bolsa methodsFor: 'accessing' stamp: 'MC 12/5/2025 20:47:16'!
actualizarBateriaGastadaEnEstadoFallaDeSensoresRecolectadoPor: unRobot

	^unRobot actualizarBateriaGastadaEnEstadoFallaDeSensoresRecolectandoUnaBolsaDeVolumen: (self volumen). ! !

!Bolsa methodsFor: 'accessing' stamp: 'MC 12/5/2025 20:50:34'!
actualizarBateriaGastadaEnEstadoFallaMecanicaRecolectadoPor: unRobot

	^unRobot actualizarBateriaGastadaEnEstadoFallaMecanicaRecolectandoUnaBolsaDeVolumen: (self volumen). ! !

!Bolsa methodsFor: 'accessing' stamp: 'MC 12/5/2025 20:53:45'!
actualizarBateriaGastadaEnEstadoFuncionamientoNormalRecolectadoPor: unRobot

	^unRobot actualizarBateriaGastadaEnEstadoFuncionamientoNormalRecolectandoUnaBolsaDeVolumen: (self volumen).! !

!Bolsa methodsFor: 'accessing' stamp: 'MC 12/5/2025 20:11:24'!
alturaParaValidarAlturaMaxima

	^0*centimeter! !


!classDefinition: #Caja category: 'IS1-2c2025-1erRecuperatorio'!
Paquete subclass: #Caja
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'IS1-2c2025-1erRecuperatorio'!


!Caja methodsFor: 'evento - acceso' stamp: 'MC 12/5/2025 20:48:53'!
actualizarBateriaGastadaEnEstadoFallaDeSensoresRecolectadoPor: unRobot

	^unRobot actualizarBateriaGastadaEnEstadoFallaDeSensoresRecolectandoUnaCajaDeVolumen: (self volumen).! !

!Caja methodsFor: 'evento - acceso' stamp: 'MC 12/5/2025 20:50:51'!
actualizarBateriaGastadaEnEstadoFallaMecanicaRecolectadoPor: unRobot

	^unRobot actualizarBateriaGastadaEnEstadoFallaMecanicaRecolectandoUnaCajaDeVolumen: (self volumen). ! !

!Caja methodsFor: 'evento - acceso' stamp: 'MC 12/5/2025 20:54:07'!
actualizarBateriaGastadaEnEstadoFuncionamientoNormalRecolectadoPor: unRobot

	^unRobot actualizarBateriaGastadaEnEstadoFuncionamientoNormalRecolectandoUnaCajaDeVolumen: (self volumen).! !

!Caja methodsFor: 'evento - acceso' stamp: 'MC 12/5/2025 20:10:44'!
alturaParaValidarAlturaMaxima
 
	^alturaPaquete copy. ! !


!classDefinition: #Robot category: 'IS1-2c2025-1erRecuperatorio'!
Object subclass: #Robot
	instanceVariableNames: 'estado trailer bateria'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'IS1-2c2025-1erRecuperatorio'!

!Robot methodsFor: 'initialization' stamp: 'MC 12/5/2025 19:43:02'!
initializeConTrailer: unTrailer 

	estado := EstadoFuncionamientoNormal conRobot: self.
	bateria := (100*gram*meter).
	trailer := unTrailer.! !


!Robot methodsFor: 'evento - acceso' stamp: 'MC 12/5/2025 17:30:55'!
haRecoletado: unaBolsa

	^trailer includes: unaBolsa. ! !

!Robot methodsFor: 'evento - acceso' stamp: 'MC 12/5/2025 21:35:04'!
tieneBateria

	(bateria = (0*gram*meter)) ifTrue: [self quedoFueraDeServicio]. ! !

!Robot methodsFor: 'evento - acceso' stamp: 'MC 12/5/2025 20:18:31'!
tieneBateria: unVolumenDeBateriaAVerificar

	^bateria = unVolumenDeBateriaAVerificar. ! !

!Robot methodsFor: 'evento - acceso' stamp: 'MC 12/5/2025 19:42:33'!
tieneBateriaLlena
	
	^bateria = (100*gram*meter)! !

!Robot methodsFor: 'evento - acceso' stamp: 'MC 12/5/2025 19:31:36'!
tieneEstadoFueraDeServicio

	^estado isKindOf: EstadoFueraDeServicio ! !

!Robot methodsFor: 'evento - acceso' stamp: 'MC 12/5/2025 18:35:27'!
tieneEstadoFuncionamientoNormal

	^estado isKindOf: EstadoFuncionamientoNormal! !

!Robot methodsFor: 'evento - acceso' stamp: 'MC 12/5/2025 17:48:22'!
tieneTrailerDeCapacidadPeso: unPesoMaximo yAltura: unaAlturaMaxima

	^trailer esDeCapacidadPeso: unPesoMaximo yAltura: unaAlturaMaxima. 
	
	! !

!Robot methodsFor: 'evento - acceso' stamp: 'MC 12/5/2025 17:21:06'!
tieneTrailerVacio

	^trailer isEmpty.! !


!Robot methodsFor: 'accion - recolectar' stamp: 'MC 12/5/2025 20:46:03'!
enEstadoFallaDeSensoresRecolecta: unPaquete

	unPaquete actualizarBateriaGastadaEnEstadoFallaDeSensoresRecolectadoPor: self. 
	trailer add: unPaquete. ! !

!Robot methodsFor: 'accion - recolectar' stamp: 'MC 12/5/2025 20:46:14'!
enEstadoFallaMecanicaRecolecta: unPaquete

	unPaquete actualizarBateriaGastadaEnEstadoFallaMecanicaRecolectadoPor: self. 
	trailer add: unPaquete. ! !

!Robot methodsFor: 'accion - recolectar' stamp: 'MC 12/5/2025 18:40:45'!
enEstadoFueraDeServicioRecolecta: unPaquete

	self error: Robot errorRobotNoPuedeRecolectarEnEstadoFueraDeServicio! !

!Robot methodsFor: 'accion - recolectar' stamp: 'MC 12/5/2025 20:46:30'!
enEstadoFuncionamientoNormalRecolecta: unPaquete

	unPaquete actualizarBateriaGastadaEnEstadoFuncionamientoNormalRecolectadoPor: self. 
	trailer add: unPaquete. ! !

!Robot methodsFor: 'accion - recolectar' stamp: 'MC 12/5/2025 21:33:24'!
recolectaUnPaquete: unPaquete
	
	^estado robotIntentaRecolectarUnPaquete: unPaquete 
	 ! !


!Robot methodsFor: 'accion - despachar' stamp: 'MC 12/5/2025 19:20:32'!
despacharAlCentro: unCentroDeDespacho

	^estado robotoIntentaDespacharAUnCentro: unCentroDeDespacho. 


! !

!Robot methodsFor: 'accion - despachar' stamp: 'MC 12/5/2025 19:24:27'!
enEstadoFallaDeSensoresDespachaAlCentro: unCentroDeDespacho

	self error: Robot errorRobotNoPuedeDespacharEnEstadoFallaDeSensores. ! !

!Robot methodsFor: 'accion - despachar' stamp: 'MC 12/5/2025 21:27:12'!
enEstadoFallaMecanicaDespachaAlCentro: unCentroDeDespacho

	estado := EstadoFueraDeServicio conRobot: self. 
	^unCentroDeDespacho despachar: trailer delRobot: self.! !

!Robot methodsFor: 'accion - despachar' stamp: 'MC 12/5/2025 19:23:42'!
enEstadoFueraDeServicioDespachaAlCentro: unCentroDeDespacho

	self error: Robot errorRobotNoPuedeDespacharEnEstadoFueraDeServicio. ! !

!Robot methodsFor: 'accion - despachar' stamp: 'MC 12/5/2025 21:27:12'!
enEstadoFuncionameintoNormalDespachaAlCentro: unCentroDeDespacho

	^unCentroDeDespacho despachar: trailer delRobot: self. ! !


!Robot methodsFor: 'validacion' stamp: 'MC 12/5/2025 21:09:49'!
validarSiEsPosibleRecolectar: unVolumenDeBateriaGastada

	(unVolumenDeBateriaGastada > bateria) ifTrue: [self error: Robot errorRobotNoTieneSuficienteBateriaParaRecolectarElPaquete ]. ! !


!Robot methodsFor: 'evento - actualizacion' stamp: 'MC 12/5/2025 21:49:01'!
actualizarBateriaGastadaEnEstadoFallaDeSensoresRecolectandoUnaBolsaDeVolumen: elVolumenDeLaBolsa 
	
	|bateriaGastada|
	bateriaGastada := elVolumenDeLaBolsa.
	self actualizarNivelDeBateriaCon: bateriaGastada. 
! !

!Robot methodsFor: 'evento - actualizacion' stamp: 'MC 12/5/2025 21:49:29'!
actualizarBateriaGastadaEnEstadoFallaDeSensoresRecolectandoUnaCajaDeVolumen: elVolumenDeLaCaja

	|bateriaGastada|
	bateriaGastada := elVolumenDeLaCaja*2.
	self actualizarNivelDeBateriaCon: bateriaGastada. ! !

!Robot methodsFor: 'evento - actualizacion' stamp: 'MC 12/5/2025 21:49:34'!
actualizarBateriaGastadaEnEstadoFallaMecanicaRecolectandoUnaBolsaDeVolumen: elVolumenDeLaBolsa

	|bateriaGastada|
	bateriaGastada := elVolumenDeLaBolsa*2.
	self actualizarNivelDeBateriaCon: bateriaGastada. ! !

!Robot methodsFor: 'evento - actualizacion' stamp: 'MC 12/5/2025 21:49:39'!
actualizarBateriaGastadaEnEstadoFallaMecanicaRecolectandoUnaCajaDeVolumen: elVolumenDeLaCaja

	|bateriaGastada|
	bateriaGastada := elVolumenDeLaCaja*4. 
	self actualizarNivelDeBateriaCon: bateriaGastada.! !

!Robot methodsFor: 'evento - actualizacion' stamp: 'MC 12/5/2025 21:49:43'!
actualizarBateriaGastadaEnEstadoFuncionamientoNormalRecolectandoUnaBolsaDeVolumen: elVolumenDeLaBolsa

	|bateriaGastada|
	bateriaGastada := elVolumenDeLaBolsa.
	self actualizarNivelDeBateriaCon: bateriaGastada. ! !

!Robot methodsFor: 'evento - actualizacion' stamp: 'MC 12/5/2025 21:49:50'!
actualizarBateriaGastadaEnEstadoFuncionamientoNormalRecolectandoUnaCajaDeVolumen: elVolumenDeLaCaja

	|bateriaGastada|
	bateriaGastada := elVolumenDeLaCaja*2.
	self actualizarNivelDeBateriaCon: bateriaGastada.! !

!Robot methodsFor: 'evento - actualizacion' stamp: 'MC 12/5/2025 21:49:19'!
actualizarNivelDeBateriaCon: unidadesDeBateriaGastada

	self validarSiEsPosibleRecolectar: unidadesDeBateriaGastada. 
	bateria := bateria - unidadesDeBateriaGastada. 
	self tieneBateria. ! !

!Robot methodsFor: 'evento - actualizacion' stamp: 'MC 12/5/2025 17:47:08'!
cambioTrailer: unNuevoTrailer
	
	trailer := unNuevoTrailer! !

!Robot methodsFor: 'evento - actualizacion' stamp: 'MC 12/5/2025 19:06:41'!
quedoConFallaDeSensores

	estado := EstadoFallaDeSensores conRobot: self. ! !

!Robot methodsFor: 'evento - actualizacion' stamp: 'MC 12/5/2025 19:32:13'!
quedoConFallaMecanica
	
	estado := EstadoFallaMecanica conRobot: self. ! !

!Robot methodsFor: 'evento - actualizacion' stamp: 'MC 12/5/2025 18:36:04'!
quedoFueraDeServicio

	estado := EstadoFueraDeServicio conRobot: self. ! !

!Robot methodsFor: 'evento - actualizacion' stamp: 'MC 12/5/2025 21:58:55'!
recargarHasta100

	bateria := 100*gram*meter. ! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Robot class' category: 'IS1-2c2025-1erRecuperatorio'!
Robot class
	instanceVariableNames: ''!

!Robot class methodsFor: 'error' stamp: 'MC 12/5/2025 18:02:25'!
errorExcedeLaAlturaMaxima

	^'Trailer altura máxima'! !

!Robot class methodsFor: 'error' stamp: 'MC 12/5/2025 19:24:27'!
errorRobotNoPuedeDespacharEnEstadoFallaDeSensores

	^'Robot no puede despachar enestado falla de sensores'! !

!Robot class methodsFor: 'error' stamp: 'MC 12/5/2025 19:24:09'!
errorRobotNoPuedeDespacharEnEstadoFueraDeServicio

	^'Robot no puede despachar en estado fuera de servicio'! !

!Robot class methodsFor: 'error' stamp: 'MC 12/5/2025 17:35:25'!
errorRobotNoPuedeRecolectarEnEstadoFueraDeServicio

	^'Robot no puede recolectar en estado fuera de servicio'! !

!Robot class methodsFor: 'error' stamp: 'MC 12/5/2025 21:09:30'!
errorRobotNoTieneSuficienteBateriaParaRecolectarElPaquete
		
	^'No hay suficiente bateria para recolectar este paquete'. ! !


!Robot class methodsFor: 'instance creation' stamp: 'MC 12/5/2025 17:46:28'!
conTrailer: unTrailer
	
	^self new initializeConTrailer: unTrailer
	! !


!classDefinition: #Trailer category: 'IS1-2c2025-1erRecuperatorio'!
Object subclass: #Trailer
	instanceVariableNames: 'pesoMaximo alturaMaxima paquetes pesoActual alturaActual'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'IS1-2c2025-1erRecuperatorio'!

!Trailer methodsFor: 'validacion' stamp: 'MC 12/5/2025 20:15:18'!
esPosibleAgregarUnPaquete: unPaquete

	((alturaActual + (unPaquete alturaParaValidarAlturaMaxima)) > alturaMaxima) ifTrue: [self error: Trailer errorAlturaMaxima]. 
	((pesoActual + (unPaquete peso)) > pesoMaximo) ifTrue: [self error: Trailer errorPesoMaximo]. ! !


!Trailer methodsFor: 'despacho' stamp: 'MC 12/5/2025 19:01:03'!
despacharPaquetes

	| paquetesADespachar |
	paquetesADespachar := paquetes copy. 
	paquetes := Bag new. 
	^paquetesADespachar. ! !


!Trailer methodsFor: 'actualizacion' stamp: 'MC 12/5/2025 20:08:16'!
actualizarAlturaActual: unPaquete

	alturaActual := alturaActual + (unPaquete alturaParaValidarAlturaMaxima). ! !

!Trailer methodsFor: 'actualizacion' stamp: 'MC 12/5/2025 20:12:41'!
actualizarPesoActual: unPaquete
	
	pesoActual := pesoActual +(unPaquete peso). ! !


!Trailer methodsFor: 'events-registering' stamp: 'MC 12/5/2025 20:12:54'!
add: unPaquete
	
	self esPosibleAgregarUnPaquete: unPaquete. 
	paquetes add: unPaquete.
	self actualizarAlturaActual: unPaquete. 
	self actualizarPesoActual: unPaquete. ! !


!Trailer methodsFor: 'initialization' stamp: 'MC 12/5/2025 20:01:24'!
initializeDeCapacidadPeso: unPesoMaximo yAltura: unaAlturaMaxima 
	
	paquetes := Bag new. 
	
	pesoMaximo := unPesoMaximo.
	pesoActual := 0*gram. 
	
	alturaMaxima := unaAlturaMaxima.
	alturaActual := 0*centimeter. 
	! !


!Trailer methodsFor: 'events-accessing' stamp: 'MC 12/5/2025 17:49:13'!
esDeCapacidadPeso: unPesoMaximo yAltura: unaAlturaMaxima 
	
	^(pesoMaximo = unPesoMaximo) and: [alturaMaxima = unaAlturaMaxima].! !

!Trailer methodsFor: 'events-accessing' stamp: 'MC 12/5/2025 18:02:52'!
includes: unPaquete

	^paquetes includes: unPaquete! !

!Trailer methodsFor: 'events-accessing' stamp: 'MC 12/5/2025 18:02:52'!
isEmpty

	^paquetes isEmpty. ! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Trailer class' category: 'IS1-2c2025-1erRecuperatorio'!
Trailer class
	instanceVariableNames: ''!

!Trailer class methodsFor: 'instance creation' stamp: 'MC 12/5/2025 17:45:44'!
deCapacidadPeso: unPesoMaximo yAltura: unaAlturaMaxima
	
	^self new initializeDeCapacidadPeso: unPesoMaximo yAltura: unaAlturaMaxima! !


!Trailer class methodsFor: 'error' stamp: 'MC 12/5/2025 18:21:50'!
errorAlturaMaxima

	^'Trailer altura máxima'! !

!Trailer class methodsFor: 'error' stamp: 'MC 12/5/2025 18:27:40'!
errorPesoMaximo

	^'Trailer peso máximo'! !


!classDefinition: #TestRobot category: 'IS1-2c2025-1erRecuperatorio'!
TestCase subclass: #TestRobot
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'IS1-2c2025-1erRecuperatorio'!

!TestRobot methodsFor: 'tests' stamp: 'MC 12/5/2025 19:48:14'!
test01UnRobotIniciaConEstadoFuncionamientoNormalYUnTrailerVacio

	| robot |
	robot := Robot conTrailer: (Trailer deCapacidadPeso: (1000*gram) yAltura: (20*centimeter)).  
	
	self assert: robot tieneTrailerVacio. 
	self assert: robot tieneEstadoFuncionamientoNormal. ! !

!TestRobot methodsFor: 'tests' stamp: 'MC 12/5/2025 20:01:42'!
test02UnRobotIniciaConEstadoFuncionamientoNormalPuedeRecolectarUnPaquete

	| robot unaBolsa |
	robot := Robot conTrailer: (Trailer deCapacidadPeso: (1000*gram) yAltura: (20*centimeter)). 
	unaBolsa := Bolsa dePeso: (250*gram) yAltura: (5*centimeter). 
	
	robot recolectaUnPaquete: unaBolsa.  
	
	self deny: robot tieneTrailerVacio. 
	self assert: (robot haRecoletado: unaBolsa). ! !

!TestRobot methodsFor: 'tests' stamp: 'MC 12/5/2025 20:02:05'!
test03UnRobotIniciaConEstadoFueraDeServicioNoPuedeRecolectarPaquetes

	| robot unaBolsa |
	robot := Robot conTrailer: (Trailer deCapacidadPeso: (1000*gram) yAltura: (20*centimeter)). 
	unaBolsa := Bolsa dePeso: (250*gram) yAltura: (5*centimeter). 
	
	robot quedoFueraDeServicio. 
	self should: 
		[robot recolectaUnPaquete: unaBolsa]
		raise: Error - MessageNotUnderstood
		withExceptionDo: [:ex | self assert: ex messageText equals: Robot errorRobotNoPuedeRecolectarEnEstadoFueraDeServicio.
							   self assert: robot tieneTrailerVacio.]. 
	
	  ! !

!TestRobot methodsFor: 'tests' stamp: 'MC 12/5/2025 20:02:14'!
test04RobotLlevaTrailerConMaximaAlturaYPesoConfigurable 

	| robot |
	robot := Robot conTrailer: (Trailer deCapacidadPeso: (1000*gram) yAltura: (20*centimeter)). 
	
	robot cambioTrailer: (Trailer deCapacidadPeso: (800*gram) yAltura: (30*centimeter)). 
	
	self assert: (robot tieneTrailerDeCapacidadPeso: (800*gram) yAltura: 30*centimeter). 
	
	
	
	  ! !

!TestRobot methodsFor: 'tests' stamp: 'MC 12/5/2025 20:04:11'!
test05RobotNoPuedeRecolectarExcediendoElLimiteDeAltura

	| robot caja |
	robot := Robot conTrailer: (Trailer deCapacidadPeso: (100*gram) yAltura: (20*centimeter)). 
	
	caja := robot recolectaUnPaquete: (Caja dePeso: (20*gram) yAltura: (20*centimeter)).
	caja := robot recolectaUnPaquete: (Bolsa dePeso: (20*gram) yAltura: (20*centimeter)).
	
	self should: 
		[robot recolectaUnPaquete: (Caja dePeso: (50*gram) yAltura: (10*centimeter))]
		raise: Error - MessageNotUnderstood 
		withExceptionDo: [:ex | self assert: ex messageText equals: Trailer errorAlturaMaxima. 
							   self deny: (robot haRecoletado: caja)]. 
	
	
	
	  ! !

!TestRobot methodsFor: 'tests' stamp: 'MC 12/5/2025 20:03:25'!
test06RobotNoPuedeRecolectarExcediendoElLimiteDePeso

	| robot caja bolsa1 bolsa2 |
	robot := Robot conTrailer: (Trailer deCapacidadPeso: (500*gram) yAltura: (40*centimeter)). 
	
	caja := Caja dePeso: (200*gram) yAltura: (20*centimeter).
	bolsa1 := Bolsa dePeso: (300*gram) yAltura: (5*centimeter). 
	bolsa2 := Bolsa dePeso: (100*gram) yAltura: (5*centimeter). 
	
	robot recolectaUnPaquete: caja. 
	robot recolectaUnPaquete: bolsa1. 
	
	self should: 
		[robot recolectaUnPaquete: bolsa2]
		raise: Error - MessageNotUnderstood 
		withExceptionDo: [:ex | self assert: ex messageText equals: Trailer errorPesoMaximo. 
							   self deny: (robot haRecoletado: bolsa2)]. 
	
	
	
	  ! !

!TestRobot methodsFor: 'tests' stamp: 'MC 12/5/2025 21:30:42'!
test07RobotPuedeDespacharAUnCentroDeDespachoBajoFuncionamientoNormalPaqueteQuedaEnElCentro

	| robot caja centro |
	robot := Robot conTrailer: (Trailer deCapacidadPeso: (500*gram) yAltura: (40*centimeter)). 
	centro := CentroDeDespacho conProbabilidadDeRecarga: (ProbabilidadStub new). 
	
	caja := Caja dePeso: (200*gram) yAltura: (20*centimeter).
	
	robot recolectaUnPaquete: caja. 
	robot despacharAlCentro: centro. 
	
	self assert: (robot tieneTrailerVacio). 
	self assert: (centro tienePaqueteDespachado: caja). 
	
	
	
	  ! !

!TestRobot methodsFor: 'tests' stamp: 'MC 12/5/2025 21:56:18'!
test08RobotNoPuedeDespacharAUnCentroDeDespachoBajoFallaDeSensoresPaqueteQuedaEnElCentro

	| robot caja centro |
	robot := Robot conTrailer: (Trailer deCapacidadPeso: (500*gram) yAltura: (40*centimeter)). 
	centro := CentroDeDespacho conProbabilidadDeRecarga: (ProbabilidadStub new). 
	
	caja := Caja dePeso: (200*gram) yAltura: (20*centimeter).
	
	robot recolectaUnPaquete: caja. 
	robot quedoConFallaDeSensores.
	self should: [robot despacharAlCentro: centro]
		raise: Error - MessageNotUnderstood 
		withExceptionDo: [:ex | self assert: ex messageText equals: Robot errorRobotNoPuedeDespacharEnEstadoFallaDeSensores. 
							   self deny: (robot tieneTrailerVacio). 
	                                            self deny: (centro tienePaqueteDespachado: caja). 
	                                            self assert: (robot haRecoletado: caja).]
	

	
	
	
	  ! !

!TestRobot methodsFor: 'tests' stamp: 'MC 12/5/2025 21:56:31'!
test09RobotNoPuedeDespacharAUnCentroDeDespachoBajoFueraDeServicioPaqueteQuedaEnElCentro

	| robot caja centro |
	robot := Robot conTrailer: (Trailer deCapacidadPeso: (500*gram) yAltura: (40*centimeter)). 
	centro := CentroDeDespacho conProbabilidadDeRecarga: (ProbabilidadStub new). 
	
	caja := Caja dePeso: (200*gram) yAltura: (20*centimeter).
	
	robot recolectaUnPaquete: caja. 
	robot quedoFueraDeServicio.
	self should: [robot despacharAlCentro: centro]
		raise: Error - MessageNotUnderstood 
		withExceptionDo: [:ex | self assert: ex messageText equals: Robot errorRobotNoPuedeDespacharEnEstadoFueraDeServicio. 
							   self deny: (robot tieneTrailerVacio). 
	                                            self deny: (centro tienePaqueteDespachado: caja). 
	                                            self assert: (robot haRecoletado: caja).]
	

	
	
	
	  ! !

!TestRobot methodsFor: 'tests' stamp: 'MC 12/5/2025 21:30:59'!
test10RobotQuedaEnEstadoFueraDeServicioSiPresentaFallasMecanicas

	| robot caja centro |
	robot := Robot conTrailer: (Trailer deCapacidadPeso: (50*gram) yAltura: (40*centimeter)). 
	centro := CentroDeDespacho conProbabilidadDeRecarga: (ProbabilidadStub new). 
	
	caja := Caja dePeso: (20*gram) yAltura: (20*centimeter).
	
	robot recolectaUnPaquete: caja. 
	robot quedoConFallaMecanica. 
	
	robot despacharAlCentro: centro. 
	
	self assert: (centro tienePaqueteDespachado: caja). 
	self assert: (robot tieneEstadoFueraDeServicio). 
	

	
	
	
	  ! !

!TestRobot methodsFor: 'tests' stamp: 'MC 12/5/2025 22:04:09'!
test11RobotNoPuedeDespacharSiTrailerEstaVacio

	| robot centro |
	robot := Robot conTrailer: (Trailer deCapacidadPeso: (100*gram) yAltura: (4*centimeter)). 
	centro := CentroDeDespacho conProbabilidadDeRecarga: (ProbabilidadStub new). 
	
	self should: [robot despacharAlCentro: centro] 
		raise: Error - MessageNotUnderstood 
		withExceptionDo: [:ex | self assert: ex messageText equals: CentroDeDespacho errorTrailerVacio.
							   self assert: robot tieneTrailerVacio]. 
	

	
	
	
	  ! !

!TestRobot methodsFor: 'tests' stamp: 'MC 12/5/2025 19:43:28'!
test12RobotComienzaConBateriaNivel100

	| robot |
	robot := Robot conTrailer: (Trailer deCapacidadPeso: (50*gram) yAltura: (25*centimeter)). 
	
	self assert: robot tieneBateriaLlena. 
	

	
	
	
	  ! !

!TestRobot methodsFor: 'tests' stamp: 'MC 12/5/2025 20:24:40'!
test13RobotRecolectaUnaBolsaDe100GramosY5CentimetrosDisminuyeLaBateriaEn5Unidades

	| robot bolsa |
	robot := Robot conTrailer: (Trailer deCapacidadPeso: (200*gram) yAltura: (25*centimeter)). 
	
	bolsa := Bolsa dePeso: (100*gram) yAltura: (5*centimeter). 
	robot recolectaUnPaquete: bolsa. 
	
	self assert: (robot tieneBateria: (95*gram*meter)). 
	self assert: (robot haRecoletado: bolsa). 
	

	
	
	
	  ! !

!TestRobot methodsFor: 'tests' stamp: 'MC 12/5/2025 20:25:52'!
test14RobotEnEstadoFallaDeSensoresRecolectaUnaBolsaDe100GramosY5CentimetrosDisminuyeLaBateriaEn5Unidades

	| robot bolsa |
	robot := Robot conTrailer: (Trailer deCapacidadPeso: (200*gram) yAltura: (25*centimeter)). 
	
	bolsa := Bolsa dePeso: (100*gram) yAltura: (5*centimeter). 
	robot quedoConFallaDeSensores. 
	robot recolectaUnPaquete: bolsa. 
	
	self assert: (robot tieneBateria: (95*gram*meter)). 
	self assert: (robot haRecoletado: bolsa). 
	

	
	
	
	  ! !

!TestRobot methodsFor: 'tests' stamp: 'MC 12/5/2025 20:56:59'!
test15RobotEnEstadoFallaMecanicaRecolectaUnaBolsaDe100GramosY5CentimetrosDisminuyeLaBateriaEn10Unidades

	"Duplica para Falla Mecanica"
	| robot bolsa |
	robot := Robot conTrailer: (Trailer deCapacidadPeso: (200*gram) yAltura: (25*centimeter)). 
	
	bolsa := Bolsa dePeso: (100*gram) yAltura: (5*centimeter). 
	robot quedoConFallaMecanica. 
	robot recolectaUnPaquete: bolsa. 
	
	self assert: (robot tieneBateria: (90*gram*meter)). 
	self assert: (robot haRecoletado: bolsa). 
	

	
	
	
	  ! !

!TestRobot methodsFor: 'tests' stamp: 'MC 12/5/2025 20:29:25'!
test16RobotEnEstadoFueraDeServicioNoGastaBateria

	| robot bolsa |
	robot := Robot conTrailer: (Trailer deCapacidadPeso: (200*gram) yAltura: (25*centimeter)). 
	
	bolsa := Bolsa dePeso: (100*gram) yAltura: (5*centimeter). 
	robot quedoFueraDeServicio. 
	
	self should: [robot recolectaUnPaquete: bolsa]
		raise: Error - MessageNotUnderstood 
		withExceptionDo: [:ex | self assert: ex messageText equals: Robot errorRobotNoPuedeRecolectarEnEstadoFueraDeServicio. 
							    self assert: (robot tieneBateriaLlena)].
	

	
	
	
	  ! !

!TestRobot methodsFor: 'tests' stamp: 'MC 12/5/2025 20:31:37'!
test17RobotRecolectaUnaCajaDe100GramosY5CentimetrosDisminuye10UnidadesDeBateria

	| robot caja |
	robot := Robot conTrailer: (Trailer deCapacidadPeso: (200*gram) yAltura: (25*centimeter)). 
	
	caja := Caja dePeso: (100*gram) yAltura: (5*centimeter). 
	robot recolectaUnPaquete: caja. 
	
	self assert: (robot tieneBateria: (90*gram*meter)). 
	

	
	
	
	  ! !

!TestRobot methodsFor: 'tests' stamp: 'MC 12/5/2025 20:44:33'!
test18RobotEnEstadoFallaMecanicaDupliaElConsumoDeBateria

	| robot caja bolsa |
	robot := Robot conTrailer: (Trailer deCapacidadPeso: (200*gram) yAltura: (25*centimeter)). 
	
	bolsa := Bolsa dePeso: (100*gram) yAltura: (5*centimeter). 
	caja := Caja dePeso: (100*gram) yAltura: (5*centimeter). 
	robot quedoConFallaMecanica. 
	robot recolectaUnPaquete: caja. 
	robot recolectaUnPaquete: bolsa. 
	
	self assert: (robot tieneBateria: (70*gram*meter)). 
	

	
	
	
	  ! !

!TestRobot methodsFor: 'tests' stamp: 'MC 12/5/2025 21:04:47'!
test19RobotNoPuedeRecolectarSiNoTieneSuficienteBateria

	| robot caja bolsa cajaQueNoPuedeRecolectar |
	robot := Robot conTrailer: (Trailer deCapacidadPeso: (1000*gram) yAltura: (500*centimeter)). 
	
	bolsa := Bolsa dePeso: (100*gram) yAltura: (5*centimeter). 
	caja := Caja dePeso: (100*gram) yAltura: (5*centimeter). 
	
	robot quedoConFallaMecanica. 
	robot recolectaUnPaquete: caja. 
	robot recolectaUnPaquete: bolsa. 
	
	cajaQueNoPuedeRecolectar := Caja dePeso: (200*gram) yAltura: (10*centimeter). 
	
	self should: [robot recolectaUnPaquete: cajaQueNoPuedeRecolectar] 
		raise: Error - MessageNotUnderstood 
		withExceptionDo: [:ex | self assert: ex messageText equals: Robot errorRobotNoTieneSuficienteBateriaParaRecolectarElPaquete.
							    self deny: (robot haRecoletado: cajaQueNoPuedeRecolectar)]. 
	

	
	
	
	  ! !

!TestRobot methodsFor: 'tests' stamp: 'MC 12/5/2025 21:17:48'!
test20CentroDeDespachoRecargaLaBateriaHasta100

	| robot bolsa centro |
	centro := CentroDeDespacho conProbabilidadDeRecarga: (ProbabilidadStub new). 
	robot := Robot conTrailer: (Trailer deCapacidadPeso: (1000*gram) yAltura: (500*centimeter)). 
	
	bolsa := Bolsa dePeso: (100*gram) yAltura: (5*centimeter). 
	
	robot recolectaUnPaquete: bolsa. 
	
	robot despacharAlCentro: centro. 
	
	self assert: (robot tieneBateriaLlena). 
	self assert: (robot tieneTrailerVacio). 
	

	
	
	
	  ! !

!TestRobot methodsFor: 'tests' stamp: 'MC 12/5/2025 21:40:35'!
test21RobotQueGastaTodaSuBateriaQuedaFueraDeServicio
	
	"Funcionalidad que se olvidó de implementar"
	| robot bolsa centro |
	centro := CentroDeDespacho conProbabilidadDeRecarga: (ProbabilidadStub new). 
	robot := Robot conTrailer: (Trailer deCapacidadPeso: (100*gram) yAltura: (5*centimeter)). 
	
	bolsa := Bolsa dePeso: (100*gram) yAltura: (100*centimeter). 
	
	robot recolectaUnPaquete: bolsa. 
	
	self deny: (robot tieneBateriaLlena). 
	self assert: (robot tieneEstadoFueraDeServicio). 
	

	
	
	
	  ! !

!TestRobot methodsFor: 'tests' stamp: 'MC 12/5/2025 21:54:23'!
test22CentroDeDespachoRecargaLaBateriaConProbabilidadDe50
	
	| robot bolsa centro |
	centro := CentroDeDespacho conProbabilidadDeRecarga: (ProbabilidadReal new).  
	robot := Robot conTrailer: (Trailer deCapacidadPeso: (1000*gram) yAltura: (500*centimeter)). 
	
	bolsa := Bolsa dePeso: (100*gram) yAltura: (5*centimeter). 
	
	robot recolectaUnPaquete: bolsa. 
	
	robot despacharAlCentro: centro. 
	
	"self assert: (robot tieneBateriaLlena). 
	self assert: (robot tieneTrailerVacio)."
	

	
	
	
	  ! !
