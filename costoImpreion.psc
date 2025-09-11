Funcion valor <- pedirPaginas
	Definir valor Como Entero
	Escribir "Ingrese la cantidad de paginas a imprimir: "
	Leer valor
FinFuncion

Funcion valor <- pedirPrecio
	Definir valor Como Real
	Escribir "Ingrese el precio por pagina: "
	Leer valor
FinFuncion

Funcion total <- calcularCosto(paginas, precios, cantidad)
	Definir total Como Real
	Definir i Como Entero
	total <- 0
	Para i <- 1 Hasta cantidad Hacer
		total <- total + (paginas[i] * precios[i])
	FinPara
FinFuncion

SubProceso mostrarDatos(paginas, precios, cantidad)
	Definir i Como Entero
	Para i <- 1 Hasta cantidad Hacer
		Escribir "Trabajo ", i, ": ", paginas[i], " paginas x $", precios[i], " = $", paginas[i]*precios[i]
	FinPara
FinSubProceso

SubProceso mostrarTotal(total)
	Escribir "----------------------------"
	Escribir "El costo total de impresion es: $", total
FinSubProceso

SubProceso tomardatos(paginas, precios, cantidad)
	Definir i Como Entero
	Para i <- 1 Hasta cantidad Hacer
		Escribir "TRABAJO ", i
		paginas[i] <- pedirPaginas
		precios[i] <- pedirPrecio
	FinPara
FinSubProceso

SubProceso modificarDato(paginas, precios, cantidad)
	Definir opcion, eleccion Como Entero
	Escribir "Seleccione el trabajo a modificar (1 a ", cantidad, "):"
	Leer opcion
	Si opcion >= 1 Y opcion <= cantidad Entonces
		Escribir "1. Modificar paginas"
		Escribir "2. Modificar precio"
		Leer eleccion
		Segun eleccion Hacer
			1:
				Escribir "Valor actual: ", paginas[opcion]
				Escribir "Ingrese el nuevo valor: "
				Leer paginas[opcion]
			2:
				Escribir "Valor actual: ", precios[opcion]
				Escribir "Ingrese el nuevo valor: "
				Leer precios[opcion]
			De Otro Modo:
				Escribir "Opcion invalida"
		FinSegun
	SiNo
		Escribir "Trabajo invalido"
	FinSi
FinSubProceso

Algoritmo CostoImpresion
	Definir paginas Como Entero
	Definir precios Como Real
	Definir cantidad, opcion, total Como Entero
	cantidad <- 3
	Dimension paginas[cantidad], precios[cantidad]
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
				tomardatos(paginas, precios, cantidad)
			2:
				mostrarDatos(paginas, precios, cantidad)
			3:
				total <- calcularCosto(paginas, precios, cantidad)
				mostrarTotal(total)
			4:
				modificarDato(paginas, precios, cantidad)
			5:
				Escribir "Saliendo..."
			De Otro Modo:
				Escribir "Opcion invalida"
		FinSegun
	Hasta Que opcion = 5
FinAlgoritmo
