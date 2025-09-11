Funcion añoactual <- tomarAño
	Definir añoactual Como Entero
	Escribir "Ingrese el año en el que estamos"
	leer añoactual
Fin Funcion

Funcion tomar_año(añopersonas)
	Para i <-1 Hasta 3 Hacer
		Escribir "Ingrese la edad de la persona ",i,":"
		leer añopersonas[i]
	FinPara
FinFuncion

Funcion Mostrar_datos[añopersonas]
	escribir "Las edades guardadas son:"
	para i <-1 Hasta 3 hacer
		Escribir "Persona ",i,":", añopersonas[i]
	FinPara
FinFuncion

Funcion solucion_edad (añoactual,añopersonas)
	Definir edad Como Entero
	Para i<-1 hasta 3 Hacer
		edad<-añoactual-añopersonas[i]
		Escribir "La persona ",i," nacio en ",añopersonas[i]," y tiene ", edad," años."
	FinPara
	
FinFuncion

Funcion ModificarDato(añopersonas)
    Definir Modato Como Entero
    Escribir "Ingrese la persona a la que desea modificar la edad: "
    Leer Modato
    Si Modato >= 1 Y Modato <= 3 Entonces
        Escribir "Valor actual en posicion ", Modato, ": ", añopersonas[Modato]
        Escribir "Ingrese el nuevo valor: "
        Leer añopersonas[Modato]
    Sino
        Escribir "Posicion invalida."
    FinSi
FinFuncion

Algoritmo CalcularEdadTresPersonas
	Definir añopersonas Como Real
	dimension añopersonas[3]
	
	añoactual <- tomarAño
	
	Repetir
		Escribir '===== MENU PRINCIPAL ====='
		Escribir '1. Ingresa la edad de las 3 personas '
		Escribir '2. Mostrar las edades guardadas '
		Escribir '3. Mostrar resultado final'
		Escribir '4. Modificar un dato'
		Escribir '5. Salir'
		Leer opcion
		
		Según opcion Hacer
			1:
				Escribir "============================"
				tomar_año(añopersonas)
			2:
				Escribir "============================"
				Mostrar_datos[añopersonas]
			3:
				Escribir "============================"
				solucion_edad(añoactual,añopersonas)
			4:
				Escribir "============================"
				ModificarDato(añopersonas)
			5:
				Escribir "============================"
				Escribir 'Saliendo del programa...'
			De Otro Modo:
				Escribir "============================"
				Escribir 'Opción inválida.'
		FinSegún
	Hasta Que opcion=5
FinAlgoritmo

