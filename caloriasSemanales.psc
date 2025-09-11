Funcion tomardatos(calorias_dia,suma_dia)
	
	para i <-1 hasta 7 Hacer
		Escribir "Dia ",i,":"
		TotalcaloriaDia<-0
		para p <-1 hasta 3 Hacer
			Escribir "Cuantas calorias tenia la comida ",p," del dia ",i," :"
			leer calorias_dia[i,p]
			TotalcaloriaDia<-TotalcaloriaDia+calorias_dia[i,p]
			suma_dia[i]<-TotalcaloriaDia
		FinPara
	FinPara
Fin Funcion

Funcion mostrardatos(suma_dia)
	para i<- 1 hasta 7 Hacer
		Escribir "Dia ",i,":", suma_dia[i]," calorias."
	FinPara
Fin Funcion

funcion totalcalorias<-suma_semana(suma_dia)
	definir totalcalorias Como Entero
	totalcalorias<-0
	para i<-1 hasta 7 Hacer
		totalcalorias<-totalcalorias+suma_dia[i]
	FinPara
FinFuncion
Funcion mostrarResultado(totalcalorias)
	Escribir "El total de calorias de la semana es de: ",totalcalorias
FinFuncion

funcion ModificarDato(calorias_dia,suma_dia)
    Definir dia, comida, nuevaCaloria, i Como Entero
    Definir TotalcaloriaDia Como Entero
    
    Escribir "Ingrese el día que desea modificar (1 a 7): "
    Leer dia
    
    Si dia >= 1 Y dia <= 7 Entonces
        Escribir "Ingrese la comida a modificar (1 = desayuno, 2 = almuerzo, 3 = cena): "
        Leer comida
        
        Si comida >= 1 Y comida <= 3 Entonces
            Escribir "Valor actual del día ", dia, ", comida ", comida, ": ", calorias_dia[dia, comida]
            Escribir "Ingrese el nuevo valor: "
            Leer nuevaCaloria
            calorias_dia[dia, comida] <- nuevaCaloria
            
            // Recalcular total de calorías del día
            TotalcaloriaDia <- 0
            Para i <- 1 Hasta 3 Hacer
                TotalcaloriaDia <- TotalcaloriaDia + calorias_dia[dia, i]
            FinPara
            suma_dia[dia] <- TotalcaloriaDia
            
            Escribir "Dato actualizado correctamente."
        SiNo
            Escribir "Comida inválida."
        FinSi
    SiNo
        Escribir "Día inválido."
    FinSi
Finfuncion

Algoritmo caloriasSemanales
	definir calorias_dia, suma_dia Como Entero
	Dimensionar calorias_dia[7,3],suma_dia[7]
	
	Repetir
		Escribir '===== MENU PRINCIPAL ====='
		Escribir '1. Ingresar '
		Escribir '2. Mostrar '
		Escribir '3. Mostrar resultado final'
		Escribir '4. Modificar un dato'
		Escribir '5. Salir'
		Leer opcion
		
		Según opcion Hacer
			1:
				Escribir "============================"
				tomardatos(calorias_dia,suma_dia)
			2:
				Escribir "============================"
				mostrardatos(suma_dia)
			3:
				Escribir "============================"
				totalcalorias<-suma_semana(suma_dia)
				mostrarResultado(totalcalorias)
			4:
				Escribir "============================"
				ModificarDato(calorias_dia,suma_dia)
			5:
				Escribir "============================"
				Escribir 'Saliendo del programa...'
			De Otro Modo:
				Escribir "============================"
				Escribir 'Opción inválida.'
		FinSegún
	Hasta Que opcion=5
FinAlgoritmo
