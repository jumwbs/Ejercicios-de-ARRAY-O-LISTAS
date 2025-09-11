Funcion tomardato1(peso)
	para i<- 1 Hasta 2 Hacer
		escribir "Ingrese el peso de la persona ",i,":"
		leer peso[i]
	FinPara
FinFuncion
Funcion tomardato2(altura)
	para i<- 1 Hasta 2 Hacer
		escribir "Ingrese la altura de la persona ",i,":"
		leer altura[i]
	FinPara
FinFuncion

Funcion mostrardatos(peso,altura)
	para i <-1 Hasta 2 Hacer
		Escribir "La persona ",i,"pesa ",peso[i]," kg y tiene una altura de ",altura[i],"m"
	FinPara
FinFuncion

Funcion resultado(altura,peso,imc)
	
	para i <- 1 hasta 2 Hacer
		imc[i]<- peso[i]*altura[i]^2
	FinPara
FinFuncion
Funcion mensaje(imc)
	
	para i <-1 hasta 2 Hacer
		Escribir "El IMC de la persona ",i," es de : ", imc[i]
	FinPara
FinFuncion

funcion ModificarDato(altura,peso)
    Definir cambio, Modato Como Entero
    
    Escribir "Quieres cambiar un valor de la persona 1 o 2: "
    Leer cambio
    
	Segun cambio
		caso 1: 
			Escribir "Ingrese la posicion a modificar (1. Altura o 2. Peso): "
			Leer Modato
			Segun Modato
				caso 1:
					escribir "La altura actual de la persona 1 es de:",altura[Modato]
					Escribir "Ingrese el nuevo valor: "
					Leer altura[Modato]
				caso 2:
					escribir "El peso actual de la persona 1 es de:",peso[Modato]
					Escribir "Ingrese el nuevo valor: "
					Leer peso[Modato]
			FinSegun
		caso 2:
			Escribir "Ingrese la posicion a modificar (1. Altura o 2. Peso): "
			Leer Modato
			Segun Modato
				caso 1:
					escribir "La altura actual de la persona 2 es de:",altura[Modato]
					Escribir "Ingrese el nuevo valor: "
					Leer altura[Modato]
				caso 2:
					escribir "El peso actual de la persona 2 es de:",peso[Modato]
					Escribir "Ingrese el nuevo valor: "
					Leer peso[Modato]
			FinSegun
		de otro modo:
			Escribir "ERROR."
			
	FinSegun
Finfuncion

Algoritmo CalcularIMCDosPersonas
	definir peso, altura como real
	Dimensionar peso[2], altura[2], imc[2]
	
    Repetir
		Escribir '===== MENU PRINCIPAL ====='
		Escribir '1. Ingresar '
		Escribir '2. Mostrar '
		Escribir '3. Mostrar resultado final'
		Escribir '4. Modificar un dato'
		Escribir '5. Salir'
		Leer opcion
		
		Según opcion Hacer
			1:
				Escribir "============================"
				tomardato1(peso)
				tomardato2(altura)
			2:
				Escribir "============================"
				mostrardatos(peso,altura)
			3:
				Escribir "============================"
				resultado(altura,peso,imc)
				mensaje(imc)
			4:
				Escribir "============================"
				ModificarDato(altura,peso)
			5:
				Escribir "============================"
				Escribir 'Saliendo del programa...'
			De Otro Modo:
				Escribir "============================"
				Escribir 'Opción inválida.'
		FinSegún
	Hasta Que opcion=5
FinAlgoritmo
