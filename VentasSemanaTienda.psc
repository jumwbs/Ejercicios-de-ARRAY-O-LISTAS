funcion leerventas(ventasDias)
	para i<- 1 hasta 7 Hacer
		Escribir "Venta total del dia ",i,":"
		leer ventasDias[i]
	FinPara
FinFuncion
Funcion ventaTotal<-calculartotalsemana(ventasDias)
	Definir ventaTotal,v Como Real
	ventaTotal<-0
	Para i<-1 Hasta 7 con paso 1
		ventaTotal<-ventaTotal+ventasDias[i]
	FinPara
	Escribir "La venta total de la semana fue de: $",ventaTotal
FinFuncion
Funcion mostrarLista(ventasDias)
	Para i<-1 hasta 7 Hacer
		Escribir "Dia ",i,":", ventasDias[i]
	FinPara
FinFuncion
Funcion ModificarDato(ventasDias)
    Definir Modato Como Entero
    Escribir "Ingrese la posicion a modificar: "
    Leer Modato
    Si Modato >= 1 Y Modato <= 7 Entonces
        Escribir "Valor actual en posicion ", Modato, ": ", ventasDias[Modato]
        Escribir "Ingrese el nuevo valor: "
        Leer ventasDias[Modato]
    Sino
        Escribir "Posicion invalida."
    FinSi
FinFuncion

Algoritmo VentasSemana
	Definir ventasDias Como Real
	dimension ventasDias[7]
	
	Repetir
		Escribir '===== MENU PRINCIPAL ====='
		Escribir '1. Ingresar la venta total de cada dia de la semana'
		Escribir '2. Mostrar las ventas guardadas'
		Escribir '3. Mostrar el total vendido en la semana '
		Escribir '4. Modificar un dato'
		Escribir '5. Salir'
		Leer opcion
		
		Según opcion Hacer
		1:
			leerventas(ventasDias)
		2:
			mostrarLista(ventasDias)
		3:
			ventaTotal<-calculartotalsemana(ventasDias)
		4:
			ModificarDato(ventasDias)
		5:
			Escribir 'Saliendo del programa...'
		De Otro Modo:
			Escribir 'Opción inválida.'
		FinSegún
	Hasta Que opcion=5
	
FinAlgoritmo
