Funcion numTramos <- pedirTramos
    Definir numTramos Como Entero
    Escribir "Ingrese la cantidad de tramos del viaje: "
    Leer numTramos
FinFuncion

Funcion tiempoParcial <- pedirTiempo(i)
    Definir tiempoParcial Como Real
    Escribir "Ingrese el tiempo del tramo ", i, " en horas: "
    Leer tiempoParcial
FinFuncion

SubProceso tomardatos(tiempos, numTramos)
    Definir i Como Entero
    Para i <- 1 Hasta numTramos Hacer
        tiempos[i] <- pedirTiempo(i)
    FinPara
FinSubProceso

SubProceso mostrardatos(tiempos, numTramos)
    Definir i Como Entero
    Para i <- 1 Hasta numTramos Hacer
        Escribir "Tramo ", i, ": ", tiempos[i], " horas"
    FinPara
FinSubProceso

Funcion tiempoTotal <- calcularTotal(tiempos, numTramos)
    Definir tiempoTotal Como Real
    Definir i Como Entero
    tiempoTotal <- 0
    Para i <- 1 Hasta numTramos Hacer
        tiempoTotal <- tiempoTotal + tiempos[i]
    FinPara
FinFuncion

SubProceso mostrarResultado(tiempoTotal)
    Escribir "El tiempo total de viaje es: ", tiempoTotal, " horas"
FinSubProceso

SubProceso modificarDato(tiempos, numTramos)
    Definir tramo Como Entero
    Escribir "Seleccione el tramo a modificar (1 a ", numTramos, "): "
    Leer tramo
    Si tramo >= 1 Y tramo <= numTramos Entonces
        Escribir "Valor actual: ", tiempos[tramo]
        Escribir "Ingrese el nuevo tiempo: "
        Leer tiempos[tramo]
    SiNo
        Escribir "Tramo invalido"
    FinSi
FinSubProceso

Algoritmo TiempoTotalViaje
    Definir tiempos Como Real
    Definir opcion, numTramos, tiempoTotal Como Entero
    numTramos <- pedirTramos
    Dimension tiempos[numTramos]
    Repetir
        Escribir "===== MENU PRINCIPAL ====="
        Escribir "1. Ingresar"
        Escribir "2. Mostrar"
        Escribir "3. Tiempo total"
        Escribir "4. Modificar un dato"
        Escribir "5. Salir"
        Leer opcion
        Segun opcion Hacer
            1:
                tomardatos(tiempos, numTramos)
            2:
                mostrardatos(tiempos, numTramos)
            3:
                tiempoTotal <- calcularTotal(tiempos, numTramos)
                mostrarResultado(tiempoTotal)
            4:
                modificarDato(tiempos, numTramos)
            5:
                Escribir "Saliendo..."
            De Otro Modo:
                Escribir "Opcion invalida"
        FinSegun
    Hasta Que opcion = 5
FinAlgoritmo
