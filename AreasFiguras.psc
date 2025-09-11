Funcion area <- CalcularRectangulo(base, altura)
    Definir area Como Real
    area <- base * altura
FinFuncion

Funcion area <- CalcularTriangulo(base, altura)
    Definir area Como Real
    area <- (base * altura) / 2
FinFuncion

Funcion  LeerDatos(figura, datos Por Referencia)
    Escribir "Figura ", figura
    Escribir "Ingrese la base: "
    Leer datos[figura,1]
    Escribir "Ingrese la altura: "
    Leer datos[figura,2]
FinFuncion

funcion ModificarDato(datos Por Referencia, figuras)
    Definir fig, col Como Entero
    
    Escribir "¿De qué figura quieres modificar los datos? (1 a ", figuras, "): "
    Leer fig
    
    Si fig >= 1 Y fig <= figuras Entonces
        Escribir "¿Qué deseas modificar?"
        Escribir "1. Base"
        Escribir "2. Altura"
        Leer col
        
        Si col = 1 O col = 2 Entonces
            Escribir "Valor actual: ", datos[fig, col]
            Escribir "Ingrese el nuevo valor: "
            Leer datos[fig, col]
        SiNo
            Escribir "Columna inválida."
        FinSi
    SiNo
        Escribir "Figura inválida."
    FinSi
Finfuncion

Funcion mostrardatos(figuras,datos)
	para i<-1 hasta figuras Hacer
		Si i = 1 Entonces
            Escribir "Figura ", i, " (Rectángulo) -> Base: ", datos[i,1], "  Altura: ", datos[i,2]
        SiNo
            Escribir "Figura ", i, " (Triángulo) -> Base: ", datos[i,1], "  Altura: ", datos[i,2]
        FinSi
		
	FinPara
	
FinFuncion

Algoritmo AreasFiguras
    Definir datos Como Real
    Definir area Como Real
    Definir figuras, i Como Entero
    
    figuras <- 2
    Dimension datos[figuras,2]
    
	Repetir
		Escribir '===== MENU PRINCIPAL ====='
		Escribir '1. Ingresar la base y la altura de las figuras'
		Escribir '2. Mostrar el valor de las figuras'
		Escribir '3. Calcular y mostrar el area de las figuras'
		Escribir '4. Modificar un dato'
		Escribir '5. Salir'
		Leer opcion
		
		Según opcion Hacer
	1:
		Para i <- 1 Hasta figuras Con Paso 1 Hacer
			LeerDatos(i, datos)
		Fin Para
	2:
		mostrardatos(figuras,datos)
	3:
		Escribir ""
		Escribir "===== RESULTADOS ====="
		area <- CalcularRectangulo(datos[1,1], datos[1,2])
		Escribir "Área del Rectángulo = ", area
		
		area <- CalcularTriangulo(datos[2,1], datos[2,2])
		Escribir "Área del Triángulo = ", area
		
	4:
		ModificarDato(datos, figuras)
	5:
		Escribir 'Saliendo del programa...'
	De Otro Modo:
		Escribir 'Opción inválida.'
		FinSegún
	Hasta Que opcion=5
   
FinAlgoritmo

