Funcion distancia<-dato1
	definir distancia Como Real
	Escribir "Ingrese la distancia recorrida por el carro (km): "
    Leer distancia
FinFuncion

Funcion tiempo<-dato2
	Definir tiempo Como Real
	Escribir "Ingrese el tiempo empleado por el carro (horas): "
    Leer tiempo
FinFuncion

Funcion velocidad<-operacion(distancia,tiempo)
	Definir velocidad Como Real
	velocidad<-distancia/tiempo
FinFuncion

SubProceso mensaje(distancia, tiempo, velocidad, carro)
    Escribir "Carro ", carro, ": ", distancia, " km en ", tiempo, " horas. Velocidad: ", velocidad, " km/h"
FinSubProceso

SubProceso tomardatos(distancias, tiempos, velocidades, cantidad)
	
	Para i<-1 Hasta cantidad Hacer
		Escribir "CARRO ", i
		distancias[i]<-dato1
		tiempos[i]<-dato2
		velocidades[i]<-operacion(distancias[i],tiempos[i])
	FinPara
FinSubProceso

SubProceso mostrardatos(distancias, tiempos, velocidades, cantidad)
	Definir i Como Entero
	Para i<-1 Hasta cantidad Hacer
		mensaje(distancias[i], tiempos[i], velocidades[i], i)
	FinPara
FinSubProceso

Funcion promedio<-promedioVelocidades(velocidades, cantidad)
	Definir promedio Como Real
	Definir i Como Entero
	promedio<-0
	Para i<-1 Hasta cantidad Hacer
		promedio<-promedio+velocidades[i]
	FinPara
	promedio<-promedio/cantidad
FinFuncion

SubProceso modificarDato(distancias, tiempos, velocidades, cantidad)
	Definir carro, opcion Como Entero
	Escribir "Seleccione el carro a modificar (1 a ", cantidad, "): "
	Leer carro
	Si carro>=1 Y carro<=cantidad Entonces
		Escribir "1. Distancia"
		Escribir "2. Tiempo"
		Leer opcion
		Segun opcion Hacer
			1:
				Escribir "Valor actual distancia: ", distancias[carro]
				Leer distancias[carro]
			2:
				Escribir "Valor actual tiempo: ", tiempos[carro]
				Leer tiempos[carro]
		FinSegun
		velocidades[carro]<-operacion(distancias[carro], tiempos[carro])
	SiNo
		Escribir "Carro invalido"
	FinSi
FinSubProceso

Algoritmo PromedioVelocidadCarros
	Definir distancias, tiempos, velocidades Como Real
	Definir opcion, cantidad, prom Como Entero
	cantidad<-2
	Dimension distancias[cantidad], tiempos[cantidad], velocidades[cantidad]
	Repetir
		Escribir "===== MENU PRINCIPAL ====="
		Escribir "1. Ingresar"
		Escribir "2. Mostrar"
		Escribir "3. Promedio de velocidades"
		Escribir "4. Modificar un dato"
		Escribir "5. Salir"
		Leer opcion
		Segun opcion Hacer
			1:
				tomardatos(distancias, tiempos, velocidades, cantidad)
			2:
				mostrardatos(distancias, tiempos, velocidades, cantidad)
			3:
				prom<-promedioVelocidades(velocidades, cantidad)
				Escribir "Promedio de velocidades: ", prom, " km/h"
			4:
				modificarDato(distancias, tiempos, velocidades, cantidad)
			5:
				Escribir "Saliendo..."
			De Otro Modo:
				Escribir "Opcion invalida"
		FinSegun
	Hasta Que opcion=5
FinAlgoritmo

