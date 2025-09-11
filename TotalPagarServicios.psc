Funcion valor <- pedirServicio(nombre)
	Definir valor Como Real
	Escribir "Ingrese el valor del servicio ", nombre, ": "
	Leer valor
FinFuncion

Funcion total <- calcularTotal(servicios, cantidad)
	Definir total Como Real
	Definir i Como Entero
	total <- 0
	Para i <- 1 Hasta cantidad Hacer
		total <- total + servicios[i]
	FinPara
FinFuncion

SubProceso mostrarServicios(nombres, servicios, cantidad)
	Definir i Como Entero
	Para i <- 1 Hasta cantidad Hacer
		Escribir "Servicio ", nombres[i], ": $", servicios[i]
	FinPara
FinSubProceso

SubProceso mostrarTotal(total)
	Escribir "----------------------------"
	Escribir "El total a pagar por los servicios es: $", total
FinSubProceso

SubProceso tomardatos(nombres, servicios, cantidad)
	Definir i Como Entero
	Para i <- 1 Hasta cantidad Hacer
		servicios[i] <- pedirServicio(nombres[i])
	FinPara
FinSubProceso

SubProceso modificarDato(nombres, servicios, cantidad)
	Definir opcion Como Entero
	Escribir "Seleccione el servicio a modificar (1 a ", cantidad, "):"
	Leer opcion
	Si opcion >= 1 Y opcion <= cantidad Entonces
		Escribir "Valor actual de ", nombres[opcion], ": $", servicios[opcion]
		Escribir "Ingrese el nuevo valor: "
		Leer servicios[opcion]
	SiNo
		Escribir "Servicio invalido"
	FinSi
FinSubProceso

Algoritmo TotalPagarServicios
	Definir nombres Como Cadena
	Definir servicios Como Real
	Definir cantidad, opcion, total Como Entero
	cantidad <- 3
	Dimension nombres[cantidad], servicios[cantidad]
	nombres[1] <- "Agua"
	nombres[2] <- "Luz"
	nombres[3] <- "Gas"
	Repetir
		Escribir "===== MENU PRINCIPAL ====="
		Escribir "1. Ingresar"
		Escribir "2. Mostrar"
		Escribir "3. Total a pagar"
		Escribir "4. Modificar un dato"
		Escribir "5. Salir"
		Leer opcion
		Segun opcion Hacer
			1:
				tomardatos(nombres, servicios, cantidad)
			2:
				mostrarServicios(nombres, servicios, cantidad)
			3:
				total <- calcularTotal(servicios, cantidad)
				mostrarTotal(total)
			4:
				modificarDato(nombres, servicios, cantidad)
			5:
				Escribir "Saliendo..."
			De Otro Modo:
				Escribir "Opcion invalida"
		FinSegun
	Hasta Que opcion = 5
FinAlgoritmo
