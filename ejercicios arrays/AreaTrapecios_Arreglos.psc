Funcion crear(area Por Referencia, cantidad)
	Escribir "Ingrese la posicion donde desea guardar (1 a ", cantidad, "):"
	Leer pos
	Si pos >= 1 Y pos <= cantidad Entonces
		Si area[pos] = 0 Entonces
			Escribir "Ingrese la base mayor del trapecio:"
			Leer baseMayor
			Escribir "Ingrese la base menor del trapecio:"
			Leer baseMenor
			Escribir "Ingrese la altura del trapecio:"
			Leer altura
			area[pos] <- ((baseMayor + baseMenor) * altura) / 2
			Escribir "Area registrada correctamente en la posicion ", pos
		SiNo
			Escribir "Esta posicion ya tiene un dato registrado"
		FinSi
	SiNo
		Escribir "Posicion invalida"
	FinSi
FinFuncion

Funcion mostrarv(area Por Referencia, cantidad)
	Escribir "Listado de areas de trapecios registradas:"
	Para i <- 1 Hasta cantidad Con Paso 1 Hacer
		Escribir "Posicion #", i, ": ", area[i]
	FinPara
FinFuncion

Funcion actualizar(area Por Referencia, cantidad)
	Escribir "Ingrese la posicion a actualizar (1 a ", cantidad, "):"
	Leer pos
	Si pos >= 1 Y pos <= cantidad Entonces
		Si area[pos] <> 0 Entonces
			Escribir "Ingrese la base mayor del trapecio:"
			Leer baseMayor
			Escribir "Ingrese la base menor del trapecio:"
			Leer baseMenor
			Escribir "Ingrese la altura del trapecio:"
			Leer altura
			area[pos] <- ((baseMayor + baseMenor) * altura) / 2
			Escribir "Area actualizada correctamente"
		SiNo
			Escribir "No hay ningun dato para actualizar"
		FinSi
	SiNo
		Escribir "Posicion invalida"
	FinSi
FinFuncion

Funcion eliminar(area Por Referencia, cantidad)
	Escribir "Ingrese la posicion a eliminar (1 a ", cantidad, "):"
	Leer pos
	Si pos >= 1 Y pos <= cantidad Entonces
		area[pos] <- 0
		Escribir "Area eliminada correctamente"
	SiNo
		Escribir "Posicion invalida"
	FinSi
FinFuncion

Algoritmo AreaTrapecios_Arreglos
    Definir cantidad, op, i, pos Como Entero
    Definir baseMayor, baseMenor, altura Como Real
    
    Escribir "Ingrese la cantidad de trapecios que desea almacenar"
    Leer cantidad
    Dimensionar area[cantidad]
    
    Para i <- 1 Hasta cantidad Con Paso 1 Hacer
        area[i] <- 0
    FinPara
    
    Repetir
        Escribir "  =============================="
        Escribir "||       MENU - AREAS          ||"
        Escribir "|| 1. Ingresar un trapecio     ||"
        Escribir "|| 2. Mostrar areas            ||"
        Escribir "|| 3. Actualizar un trapecio   ||"
        Escribir "|| 4. Eliminar un trapecio     ||"
        Escribir "|| 5. Salir                    ||"
        Escribir "  =============================="
        Escribir "Seleccione una opcion:"
        Leer op
        
        Segun op Hacer
            Caso 1:
				crear(area, cantidad)
            Caso 2: 
				mostrarv(area, cantidad)
            Caso 3: 
				actualizar(area, cantidad)
            Caso 4: 
				eliminar(area, cantidad)
            Caso 5:
                Escribir "Saliendo del programa..."
            De Otro Modo:
                Escribir "Opcion invalida, intente de nuevo"
        FinSegun
    Hasta Que op = 5
FinAlgoritmo
