Funcion crear(tempF Por Referencia, cantidad)
	Escribir "Ingrese la posicion donde desea guardar (1 a ", cantidad, "):"
	Leer pos
	Si pos >= 1 Y pos <= cantidad Entonces
		Si tempF[pos] = 0 Entonces
			Escribir "Ingrese la temperatura en Celsius:"
			Leer celsius
			tempF[pos] <- (celsius * 9/5) + 32
			Escribir "Temperatura convertida a Fahrenheit registrada correctamente en la posicion ", pos
		SiNo
			Escribir "Esta posicion ya tiene un dato registrado"
		FinSi
	SiNo
		Escribir "Posicion invalida"
	FinSi
FinFuncion

Funcion mostrarv(tempF Por Referencia, cantidad)
	Escribir "Listado de temperaturas en Fahrenheit registradas:"
	Para i <- 1 Hasta cantidad Con Paso 1 Hacer
		Escribir "Posicion #", i, ": ", tempF[i], " °F"
	FinPara
FinFuncion

Funcion actualizar(tempF Por Referencia, cantidad)
	Escribir "Ingrese la posicion a actualizar (1 a ", cantidad, "):"
	Leer pos
	Si pos >= 1 Y pos <= cantidad Entonces
		Si tempF[pos] <> 0 Entonces
			Escribir "Ingrese la nueva temperatura en Celsius:"
			Leer celsius
			tempF[pos] <- (celsius * 9/5) + 32
			Escribir "Temperatura actualizada correctamente"
		SiNo
			Escribir "No hay ningun dato para actualizar"
		FinSi
	SiNo
		Escribir "Posicion invalida"
	FinSi
FinFuncion

Funcion eliminar(tempF Por Referencia, cantidad)
	Escribir "Ingrese la posicion a eliminar (1 a ", cantidad, "):"
	Leer pos
	Si pos >= 1 Y pos <= cantidad Entonces
		Si tempF[pos] <> 0 Entonces
			tempF[pos] <- 0
			Escribir "Temperatura eliminada correctamente"
		SiNo
			Escribir "La posicion ya esta vacia"
		FinSi
	SiNo
		Escribir "Posicion invalida"
	FinSi
FinFuncion

Algoritmo CelsiusFahrenheit_Arreglos
	Definir cantidad, op, pos Como Entero
	Definir celsius Como Real
	
    Escribir "Ingrese la cantidad de temperaturas que desea convertir"
    Leer cantidad
    Dimensionar tempF[cantidad]
    
    Para i <- 1 Hasta cantidad Con Paso 1 Hacer
        tempF[i] <- 0
    FinPara
    
    Repetir
        Escribir "  ==============================="
        Escribir "||  MENU - CONVERSION DE TEMPS  ||"
        Escribir "|| 1. Ingresar temperatura      ||"
        Escribir "|| 2. Mostrar temperaturas      ||"
        Escribir "|| 3. Actualizar temperatura    ||"
        Escribir "|| 4. Eliminar temperatura      ||"
        Escribir "|| 5. Salir                     ||"
        Escribir "  ==============================="
        Escribir "Seleccione una opcion:"
        Leer op
        
        Segun op Hacer
            Caso 1:
				crear(tempF, cantidad)
            Caso 2: 
				mostrarv(tempF, cantidad)
            Caso 3: 
				actualizar(tempF, cantidad)
            Caso 4: 
				eliminar(tempF, cantidad)
            Caso 5:
                Escribir "Saliendo del programa..."
            De Otro Modo:
                Escribir "Opcion invalida, intente de nuevo"
        FinSegun
    Hasta Que op = 5
FinAlgoritmo
