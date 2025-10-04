Funcion crear(area Por Referencia, cantidad)
	Escribir "Ingrese la posicion donde desea guardar (1 a ", cantidad, "):"
	Leer pos
	Si pos >= 1 Y pos <= cantidad Entonces
		si area[pos] = 0 Entonces
			Escribir "Ingrese el radio del circulo:"
			Leer radio
			Area[pos] <- pi*(radio*radio)
			Escribir "Area registrada correctamente en la posicion ", pos
		SiNo
			Escribir "Esta posicion ya tiene un dato registrado"
		FinSi
	SiNo
		Escribir "Posicion invalida"
	FinSi
FinFuncion

Funcion mostrarv(area Por Referencia, cantidad)
	Escribir "Listado de areas registradas:"
	Para i <- 1 Hasta cantidad Con Paso 1 Hacer
		Escribir "Posicion #", i, ": ", Area[i]
	FinPara
FinFuncion

Funcion actualizar(area Por Referencia, cantidad)
	Escribir "Ingrese la posicion a actualizar (1 a ", cantidad, "):"
	Leer pos
	Si pos >= 1 Y pos <= cantidad Entonces
		Si Area[pos] <> 0 Entonces
			Escribir "Ingrese el radio del circulo:"
			Leer radio
			Area[pos] <- pi*(radio*radio)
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
		Area[pos] <- 0
		Escribir "Area eliminada correctamente"
	SiNo
		Escribir "Posicion invalida"
	FinSi
FinFuncion

Algoritmo AreaCirculos_Arreglos
    Definir cantidad, op, i, pos Como Entero
    Definir radio Como Real
    
    Escribir "Ingrese la cantidad de circulos que desea almacenar"
    Leer cantidad
    Dimensionar Area[cantidad]
    
    Para i <- 1 Hasta cantidad Con Paso 1 Hacer
        Area[i] <- 0
    FinPara
    
    Repetir
        Escribir "  ============================"
        Escribir "||        MENU - AREAS        ||"
        Escribir "|| 1. Ingresar un dato        ||"
        Escribir "|| 2. Leer/Mostrar            ||"
        Escribir "|| 3. Actualizar un area      ||"
        Escribir "|| 4. Eliminar un area        ||"
        Escribir "|| 5. Salir                   ||"
        Escribir "  ============================"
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
    Hasta Que opcion = 5
FinAlgoritmo
