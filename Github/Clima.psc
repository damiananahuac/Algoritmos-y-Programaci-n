Algoritmo Clima
		Definir tMax, tMin Como Real
		Definir diasregistrados, erroneas, contMax, contMin Como Entero
		Definir sumaMax, sumaMin, promMax, promMin, totalTemp, porcentajeErroneas Como Real
		
		diasRegistrados <- 0
		erroneas <- 0
		contMax <- 0
		contMin <- 0
		sumaMax <- 0
		sumaMin <- 0
		
		Escribir "Ingrese el par de temperaturas (0,0 para finalizar)"
		Escribir "Temperatura maxima del dia: "
		Leer tMax
		Escribir "Temperatura minima del dia: "
		Leer tMin
		
		Mientras NO (tMax = 0 Y tMin = 0) Hacer
			diasRegistrados <- diasRegistrados + 1
			
			
			Si tMax = 9 Entonces
				erroneas <- erroneas + 1
			SiNo
				sumaMax <- sumaMax + tMax
				contMax <- contMax + 1
			FinSi
			Si tMin = 9 Entonces
				erroneas <- erroneas + 1
			SiNo
				sumaMin <- sumaMin + tMin
				contMin <- contMin + 1
			FinSi
			
			Escribir ""
			Escribir "Temperatura maxima del dia (0,0 para finalizar): "
			Leer tMax
			Escribir "Temperatura minima del dia (0,0 para finalizar): "
			Leer tMin
			
		FinMientras
		
		Si diasRegistrados > 0 Entonces
			
			totalTemp <- diasRegistrados * 2
			
			Si contMax > 0 Entonces
				promMax <- sumaMax / contMax
			SiNo
				promMax <- 0
			FinSi
			
			Si contMin > 0 Entonces
				promMin <- sumaMin / contMin
			SiNo
				promMin <- 0
			FinSi
			
			porcentajeErroneas <- (erroneas / totalTemp) * 100
			
			Escribir "Numero total de dias registrados: ", diasRegistrados
			Escribir "Temperatura maxima promedio: ", promMax
			Escribir "Temperatura minima promedio: ", promMin
			Escribir "Numero de temperaturas erroneas: ", erroneas
			Escribir "Porcentaje de temperaturas erroneas: ", porcentajeErroneas, "%"
			
		SiNo
			Escribir "No se registraron dias."
		FinSi
		
FinAlgoritmo
