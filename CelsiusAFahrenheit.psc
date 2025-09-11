Funcion tomadato(cantidad,tempCel)
	para i<- 1 hasta cantidad Hacer
		Escribir "Ingrese la temperatura en °C #",i,":"
		leer tempCel[i]
	FinPara
FinFuncion
Funcion tempFah<-operacion(tempCel,cantidad)
	Para i<-1 hasta cantidad Hacer
		tempFah<-(tempCel[i]*(9/5)+32);
		Escribir "°C: ", tempCel[i]," == ", "°F: ",tempFah
	FinPara
	
FinFuncion

Funcion mostrargrados(cantidad,tempCel)
	para i<- 1 Hasta cantidad Hacer
		Escribir "°C #",i,": ",tempCel[i]
	FinPara
FinFuncion

Función ModificarDato(tempCel,cantidad)
Definir Modato Como Entero
Escribir 'Ingrese la posicion a modificar: '
Leer Modato
Si Modato>=1 Y Modato<=cantidad Entonces
	Escribir 'Valor actual en posicion ', Modato, ': ', tempCel[Modato]
	Escribir 'Ingrese el nuevo valor: '
	Leer tempCel[Modato]
SiNo
	Escribir 'Posicion invalida.'
FinSi
FinFunción

Algoritmo CelsiusAFahrenheit
	definir tempCel, tempFah, cantidad Como Real
	
	Escribir "Cuantos datos desea agregar a la lista:"
	leer cantidad
	Dimension tempCel[cantidad]
	Limpiar Pantalla
	Repetir
		Escribir '===== MENU PRINCIPAL ====='
		Escribir '1. Ingresar la temperatura en grados Celcius (°C)'
		Escribir '2. Mostrar las temperaturas que guarde'
		Escribir '3. Convertir a grados Farenheit °F'
		Escribir '4. Modificar un dato'
		Escribir '5. Salir'
		Leer opcion
		
		Según opcion Hacer
	1:
		tomadato(cantidad,tempCel)
	2:
		mostrargrados(cantidad,tempCel)
	3:
		tempFah<-operacion(tempCel,cantidad)
	4:
		ModificarDato(tempCel,cantidad)
	5:
		Escribir 'Saliendo del programa...'
	De Otro Modo:
		Escribir 'Opción inválida.'
		FinSegún
	Hasta Que opcion=5
FinAlgoritmo
