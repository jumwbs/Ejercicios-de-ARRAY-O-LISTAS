Función pedirprecio(lista,cantidad)
Definir i Como Entero
Para i<-1 Hasta cantidad Hacer
	Escribir 'Ingrese el valor del articulo ', i, ':'
	Leer lista[i]
FinPara

FinFunción

Función mostrarLista(lista,cantidad)
Definir i Como Entero
Para i<-1 Hasta cantidad Con Paso 1 Hacer
	Escribir 'Valor articulo ', i, ': $', lista[i]
FinPara
FinFunción

Función total <- operaciondescuento(lista,cantidad)
Definir suma Como Real
Definir total, iva Como Real
suma <- 0
Para i<-1 Hasta cantidad Hacer
	suma <- suma+lista[i]
FinPara
iva <- suma*0.19
total<-suma+descuento
Escribir "IVA: 19%"
Escribir 'El subtotal de su compra es de: $', suma
Escribir "El iva de su compra es de: $", iva
Escribir 'El total de su compra aplicado el iva es de: $', total

FinFunción

Función ModificarDato(lista,cantidad)
Definir Modato Como Entero
Escribir 'Ingrese la posicion a modificar: '
Leer Modato
Si Modato>=1 Y Modato<=cantidad Entonces
	Escribir 'Valor actual en posicion ', Modato, ': ', lista[Modato]
	Escribir 'Ingrese el nuevo valor: '
	Leer lista[Modato]
SiNo
	Escribir 'Posicion invalida.'
FinSi
FinFunción

Algoritmo CalcularTotalIva
	Definir cantidad Como Entero
	Definir precio, porcentaje, precioFinal Como Real
	Definir lista Como Real
	Escribir 'cuantos productos desea comprar:'
	Leer cantidad
	Dimensionar lista(cantidad)
	Repetir
		Escribir '===== MENU PRINCIPAL ====='
		Escribir '1. Ingresar el precio de los productos que compro'
		Escribir '2. Mostrar el valor de los productos'
		Escribir '3. Calcular y mostrar el subtotal y el total'
		Escribir '4. Modificar un dato'
		Escribir '5. Salir'
		Leer opcion
		Según opcion Hacer
	1:
		pedirprecio(lista,cantidad)
		porcentaje <- Perdirdescuento
	2:
		mostrarLista(lista,cantidad)
	3:
		total <- operaciondescuento(lista,cantidad)
	4:
		ModificarDato(lista,cantidad)
	5:
		Escribir 'Saliendo del programa...'
	De Otro Modo:
		Escribir 'Opción inválida.'
FinSegún
Hasta Que opcion=5
FinAlgoritmo