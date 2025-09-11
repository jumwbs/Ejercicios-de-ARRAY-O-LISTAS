Funcion tomaNombreYHoras(nombre,horas,cantidadPersonas)
	para i <- 1 hasta cantidadPersonas Hacer
		Escribir "Ingrese el nombre de la persona ",i,":"
		leer nombre[i]
		Escribir "Cuantas horas trabajo ",nombre[i],":"
		Leer horas[i]
	FinPara
FinFuncion

Funcion tarifaHora<-tarifa
	Definir tarifaHora Como Real
	Escribir "Ingrese cuanto le pagan por hora:"
	leer tarifaHora
FinFuncion

Funcion calcular(tarifaHora,horas,pago,cantidadPersonas)
	para i <-1 hasta cantidadPersonas Hacer
		pago[i]<-tarifaHora*horas[i]
	FinPara
FinFuncion

Funcion mensajemostrar(horas,pago,nombre,cantidadPersonas)
	para i <- 1 hasta cantidadPersonas Hacer
		escribir nombre[i]," trabajo ", horas[i], " horas y se le pagaran: $", pago[i]
	FinPara
FinFuncion

Funcion mostra_datos(Nombre, horas, cantidadPersonas)
	para i <-1 Hasta cantidadPersonas Hacer
		Escribir nombre[i]," trabajo ", horas[i], " horas."
	FinPara
FinFuncion

Funcion ModificarDato(horas)
    Definir Modato Como Entero
    Escribir "Ingrese la posicion a modificar: "
    Leer Modato
    Si Modato >= 1 Y Modato <= 5 Entonces
        Escribir "Valor actual en posicion ", Modato, ": ", horas[Modato]
        Escribir "Ingrese el nuevo valor: "
        Leer horas[Modato]
    Sino
        Escribir "Posicion invalida."
    FinSi
FinFuncion

Algoritmo CalcularCostoPorTiempo
	definir cantidadPersonas Como entero
	Definir nombre Como Caracter
	
	Escribir "Cuantas personas van a ingresar las horas que trabajaron?"
	leer cantidadPersonas
	dimension nombre[cantidadPersonas],horas[cantidadPersonas],pago[cantidadPersonas]
	
	Repetir
		Escribir '===== MENU PRINCIPAL ====='
		Escribir '1. Ingresar la tarifa y datos de las personas '
		Escribir '2. Mostrar datos guardados'
		Escribir '3. Mostrar resultado final'
		Escribir '4. Modificar un dato'
		Escribir '5. Salir'
		Leer opcion
		
		Según opcion Hacer
			1:
				Escribir "============================"
				tarifaHora<-tarifa
				tomaNombreYHoras(nombre,horas,cantidadPersonas)
			2:
				Escribir "============================"
				mostra_datos(Nombre, horas, cantidadPersonas)
			3:
				Escribir "============================"
				calcular(tarifaHora,horas,pago,cantidadPersonas)
				mensajemostrar(horas,pago,nombre,cantidadPersonas)
			4:
				Escribir "============================"
				ModificarDato(horas)
			5:
				Escribir "============================"
				Escribir 'Saliendo del programa...'
			De Otro Modo:
				Escribir "============================"
				Escribir 'Opción inválida.'
		FinSegún
	Hasta Que opcion=5
FinAlgoritmo
