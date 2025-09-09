Algoritmo PromedioTresNotas
    Definir notas Como Real
    Definir opcion Como Entero
    Dimension notas[3]
    
    Repetir
        Escribir "===== MENU PRINCIPAL ====="
        Escribir "1. Ingresar las 3 notas"
        Escribir "2. Mostrar las notas ingresadas"
        Escribir "3. Calcular y mostrar el promedio"
		Escribir "4. Modificar dato"
        Escribir "5. Salir"
        Leer opcion
        
        Segun opcion Hacer
            Caso 1:
                IngresarNotas(notas)
            Caso 2:
                MostrarNotas(notas)
            Caso 3:
                Escribir "El promedio de las 3 notas es: ", CalcularPromedio(notas)
            Caso 4:
                ModificarDato(notas)
			caso 5:
				Escribir "Saliendo del programa..."
            De Otro Modo:
                Escribir "Opción inválida."
        FinSegun
    Hasta Que opcion = 5
FinAlgoritmo

// ====== FUNCIONES Y SUBPROCESOS ======

// Función para ingresar las notas
Funcion IngresarNotas(notas)
    Definir i Como Entero
    Para i <- 1 Hasta 3 Hacer
        Repetir
            Escribir "Ingrese la nota de la materia ", i, " (0.0 - 5.0): "
            Leer notas[i]
        Hasta Que notas[i] >= 0 Y notas[i] <= 5
    FinPara
FinFuncion

// Función para mostrar las notas
Funcion MostrarNotas(notas)
    Definir i Como Entero
    Escribir "Notas registradas:"
    Para i <- 1 Hasta 3 Hacer
        Escribir "Materia ", i, ": ", notas[i]
    FinPara
FinFuncion

// Función para calcular promedio
Funcion promedio <- CalcularPromedio(notas Por Referencia)
    Definir i Como Entero
    Definir suma, promedio Como Real
    suma <- 0
    Para i <- 1 Hasta 3 Hacer
        suma <- suma + notas[i]
    FinPara
    promedio <- suma / 3
FinFuncion

Función ModificarDato(notas)
Definir Modato Como Entero
Escribir 'Ingrese la posicion a modificar: '
Leer Modato
Si Modato>=1 Y Modato<=3 Entonces
	Escribir 'Valor actual en posicion ', Modato, ': ', notas[Modato]
	Escribir 'Ingrese el nuevo valor: '
	Leer notas[Modato]
SiNo
	Escribir 'Posicion invalida.'
FinSi
FinFunción

