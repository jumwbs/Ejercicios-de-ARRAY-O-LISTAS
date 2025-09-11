Funcion unidades <- pedirUnidades(producto)
	Definir unidades Como Entero
	Escribir "Ingrese la cantidad vendida del producto ", producto, ":"
	Leer unidades
FinFuncion

Funcion precio <- pedirPrecio(producto)
	Definir precio Como Real
	Escribir "Ingrese el precio del producto ", producto, ":"
	Leer precio
FinFuncion

Funcion subtotal <- calcularSubtotal(unidades, precio)
	Definir subtotal Como Real
	subtotal <- unidades * precio
FinFuncion

SubProceso mostrarSubtotal(producto, unidades, subtotal)
	Escribir "Producto ", producto, " - Unidades: ", unidades, " - Subtotal: $", subtotal
FinSubProceso

SubProceso mostrarTotal(total)
	Escribir "----------------------------"
	Escribir "Total a pagar: $", total
FinSubProceso

SubProceso tomardatos(unidades, precios, subtotales, cantidad)
	Definir i Como Entero
	Para i <- 1 Hasta cantidad Hacer
		unidades[i] <- pedirUnidades(i)
		precios[i] <- pedirPrecio(i)
		subtotales[i] <- calcularSubtotal(unidades[i], precios[i])
	FinPara
FinSubProceso

SubProceso mostrardatos(unidades, precios, subtotales, cantidad)
	Definir i Como Entero
	Para i <- 1 Hasta cantidad Hacer
		mostrarSubtotal(i, unidades[i], subtotales[i])
	FinPara
FinSubProceso

Funcion total <- calcularTotal(subtotales, cantidad)
	Definir total Como Real
	Definir i Como Entero
	total <- 0
	Para i <- 1 Hasta cantidad Hacer
		total <- total + subtotales[i]
	FinPara
FinFuncion

SubProceso modificarDato(unidades, precios, subtotales, cantidad)
	Definir producto, opcion Como Entero
	Escribir "Seleccione el producto a modificar (1 a ", cantidad, "):"
	Leer producto
	Si producto >= 1 Y producto <= cantidad Entonces
		Escribir "1. Unidades"
		Escribir "2. Precio"
		Leer opcion
		Segun opcion Hacer
			1:
				Escribir "Valor actual unidades: ", unidades[producto]
				Leer unidades[producto]
			2:
				Escribir "Valor actual precio: ", precios[producto]
				Leer precios[producto]
		FinSegun
		subtotales[producto] <- calcularSubtotal(unidades[producto], precios[producto])
	SiNo
		Escribir "Producto invalido"
	FinSi
FinSubProceso

Algoritmo VentaProductosConFunciones
	Definir unidades, precios, subtotales Como Real
	Definir opcion, cantidad, total Como Entero
	cantidad <- 3
	Dimension unidades[cantidad], precios[cantidad], subtotales[cantidad]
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
				tomardatos(unidades, precios, subtotales, cantidad)
			2:
				mostrardatos(unidades, precios, subtotales, cantidad)
			3:
				total <- calcularTotal(subtotales, cantidad)
				mostrarTotal(total)
			4:
				modificarDato(unidades, precios, subtotales, cantidad)
			5:
				Escribir "Saliendo..."
			De Otro Modo:
				Escribir "Opcion invalida"
		FinSegun
	Hasta Que opcion = 5
FinAlgoritmo
