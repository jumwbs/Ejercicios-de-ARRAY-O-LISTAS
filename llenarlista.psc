Algoritmo llenarlista
	Definir n,i Como Entero
	Definir lista Como Entero
	Dimensionar lista[5]
	para i <- 1 Hasta 5 Hacer
		Escribir "Ingrese un numero para la posicion ",i,":";
		leer n
		lista[i]<-n
	FinPara
	Escribir "Los numero guardados en la lista son:"
	para i <- 1 Hasta 5 Hacer
		Escribir "El numero que se guardo en la posicion ",i," es: ", lista[i]
	FinPara
	
FinAlgoritmo
