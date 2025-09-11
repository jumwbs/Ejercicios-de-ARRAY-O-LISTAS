Funcion tomaringresos(cantingresos,ingresos)
	Escribir "======================"
	para i<- 1 hasta cantingresos Hacer
		Escribir "Ingrese la cantidad del ingreso ",i,":"
		leer ingresos[i]
	FinPara
FinFuncion

Funcion tomargastos(gastos, cantgastos)
	Escribir "======================"
	para i<- 1 hasta cantgastos Hacer
		Escribir "Ingrese la cantidad del gasto ",i,":"
		leer gastos[i]
	FinPara
FinFuncion

Funcion mostrar_Ingresos_Gastos(ingresos,gastos,cantgastos,cantingresos)
	Escribir "======================"
	escribir "Sus ingresos fueron de:"
	Para i<- 1 hasta cantingresos Hacer
		Escribir "Ingreso ",i,":", ingresos[i]
	FinPara
	
	escribir "Sus gastos fueron de:"
	Para i<- 1 hasta cantgastos Hacer
		Escribir "Gasto ",i,":", gastos[i]
	FinPara
FinFuncion

Funcion calcularGanacia(ingresos,gastos,cantgastos,cantingresos)
	Escribir "======================"
	Definir total_ingresos, total_gastos, ganacias Como Real
	total_gastos<-0
	total_ingresos<-0
	Para i <- 1 Hasta cantingresos Hacer
		total_ingresos<-total_ingresos+ingresos[i]
	FinPara
	Para i<-1 Hasta cantgastos Hacer
		total_gastos<-total_gastos+gastos[i]
	FinPara
	ganacias<-total_ingresos-total_gastos
	Escribir "Ingresos: $",total_ingresos
	Escribir "Gastos: $",total_gastos
	Escribir "Su ganancia neta fue de: $", ganacias
FinFuncion

funcion ModificarDato(ingresos,gastos,cantgastos,cantingresos)
    Definir cambio, Modato Como Entero
    
    Escribir "Quieres cambiar valor (1. Ingresos o 2. Gatos). Selecciona una opcion: "
    Leer cambio
    
	Segun cambio
		caso 1: 
			Escribir "Ingrese la posicion a modificar: "
			Leer Modato
			Si Modato >= 1 Y Modato <= cantingresos Entonces
				Escribir "Valor actual en posicion ", Modato, ": ", ingresos[Modato]
				Escribir "Ingrese el nuevo valor: "
				Leer ingresos[Modato]
			Sino
				Escribir "Posicion invalida."
			FinSi
		caso 2:
			Escribir "Ingrese la posicion a modificar: "
			Leer Modato
			Si Modato >= 1 Y Modato <= cantgastos Entonces
				Escribir "Valor actual en posicion ", Modato, ": ", gastos[Modato]
				Escribir "Ingrese el nuevo valor: "
				Leer gastos[Modato]
			Sino
				Escribir "Posicion invalida."
			FinSi
		de otro modo:
			Escribir "ERROR."
		
	FinSegun
Finfuncion

Algoritmo CalcularGananciaTotal
	Definir ingresos, gastos Como Real
	Definir cantgastos, cantingresos Como Entero
	
	Escribir "Que cantidad de ingresos tuvo en el mes?"
	leer cantingresos
	Escribir "Que cantidad de gastos tuvo en el mes?"
	leer cantgastos
	Dimension ingresos[cantingresos], gastos[cantgastos]
	
	Repetir
		Escribir '===== MENU PRINCIPAL ====='
		Escribir '1. Ingresa sus ingresos y gastos'
		Escribir '2. Mostrar lista de datos guardados '
		Escribir '3. Mostrar ganacia final'
		Escribir '4. Modificar un dato'
		Escribir '5. Salir'
		Leer opcion
		
		Según opcion Hacer
		1:
			tomaringresos(cantingresos, ingresos)
			tomargastos(gastos, cantgastos)
		2:
			mostrar_Ingresos_Gastos(ingresos,gastos,cantgastos,cantingresos)
		3:
			calcularGanacia(ingresos,gastos,cantgastos,cantingresos)
		4:
			ModificarDato(ingresos,gastos,cantgastos,cantingresos)
		5:
			Escribir "======================"
			Escribir 'Saliendo del programa...'
		De Otro Modo:
			Escribir "======================"
			Escribir 'Opción inválida.'
		FinSegún
	Hasta Que opcion=5
FinAlgoritmo
