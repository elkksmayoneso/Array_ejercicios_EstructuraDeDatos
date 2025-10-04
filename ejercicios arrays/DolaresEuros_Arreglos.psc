Funcion crear(euros Por Referencia, cantidad)
	Escribir "Ingrese la posicion donde desea guardar (1 a ", cantidad, "):"
	Leer pos
	Si pos >= 1 Y pos <= cantidad Entonces
		Si euros[pos] = 0 Entonces
			Escribir "Ingrese la cantidad en Dólares (USD):"
			Leer dolares
			euros[pos] <- dolares * 0.85
			Escribir "Conversión realizada: ", dolares, " USD = ", euros[pos], " EUR"
			Escribir "Dato registrado correctamente en la posicion ", pos
		SiNo
			Escribir "Esta posicion ya tiene un dato registrado"
		FinSi
	SiNo
		Escribir "Posicion invalida"
	FinSi
FinFuncion

Funcion mostrarv(euros Por Referencia, cantidad)
	Escribir "Listado de conversiones a Euros registradas:"
	Para i <- 1 Hasta cantidad Con Paso 1 Hacer
		Escribir "Posicion #", i, ": ", euros[i], " EUR"
	FinPara
FinFuncion

Funcion actualizar(euros Por Referencia, cantidad)
	Escribir "Ingrese la posicion a actualizar (1 a ", cantidad, "):"
	Leer pos
	Si pos >= 1 Y pos <= cantidad Entonces
		Si euros[pos] <> 0 Entonces
			Escribir "Ingrese la nueva cantidad en Dólares (USD):"
			Leer dolares
			euros[pos] <- dolares * 0.85
			Escribir "Dato actualizado: ", dolares, " USD = ", euros[pos], " EUR"
		SiNo
			Escribir "No hay ningun dato para actualizar"
		FinSi
	SiNo
		Escribir "Posicion invalida"
	FinSi
FinFuncion

Funcion eliminar(euros Por Referencia, cantidad)
	Escribir "Ingrese la posicion a eliminar (1 a ", cantidad, "):"
	Leer pos
	Si pos >= 1 Y pos <= cantidad Entonces
		Si euros[pos] <> 0 Entonces
			euros[pos] <- 0
			Escribir "Dato eliminado correctamente"
		SiNo
			Escribir "La posicion ya esta vacia"
		FinSi
	SiNo
		Escribir "Posicion invalida"
	FinSi
FinFuncion

Algoritmo DolaresEuros_Arreglos
	Definir cantidad, op, pos Como Entero
	Definir dolares Como Real
	
    Escribir "Ingrese la cantidad de conversiones que desea realizar"
    Leer cantidad
    Dimensionar euros[cantidad]
    
    Para i <- 1 Hasta cantidad Con Paso 1 Hacer
        euros[i] <- 0
    FinPara
    
    Repetir
        Escribir "  ==============================="
        Escribir "||  MENU - CONVERSION USD->EUR  ||"
        Escribir "|| 1. Ingresar monto en USD     ||"
        Escribir "|| 2. Mostrar conversiones      ||"
        Escribir "|| 3. Actualizar conversion     ||"
        Escribir "|| 4. Eliminar conversion       ||"
        Escribir "|| 5. Salir                     ||"
        Escribir "  ==============================="
        Escribir "Seleccione una opcion:"
        Leer op
        
        Segun op Hacer
            Caso 1:
				crear(euros, cantidad)
            Caso 2: 
				mostrarv(euros, cantidad)
            Caso 3: 
				actualizar(euros, cantidad)
            Caso 4: 
				eliminar(euros, cantidad)
            Caso 5:
                Escribir "Saliendo del programa..."
            De Otro Modo:
                Escribir "Opcion invalida, intente de nuevo"
        FinSegun
    Hasta Que op = 5
FinAlgoritmo

