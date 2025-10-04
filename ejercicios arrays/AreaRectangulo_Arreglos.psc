Funcion crear(area Por Referencia, cantidad)
	Escribir "Ingrese la posicion donde desea guardar (1 a ", cantidad, "):"
	Leer pos
	Si pos >= 1 Y pos <= cantidad Entonces
		si area[pos] = 0 Entonces
		Escribir "Ingrese el lado 1 del rectangulo:"
		Leer lado1
		Escribir "Ingrese el lado 2 del rectangulo:"
		Leer lado2
		Area[pos] <- lado1 * lado2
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
		Escribir "Posicion ", i, ": ", Area[i]
	FinPara
FinFuncion

Funcion actualizar(area Por Referencia, cantidad)
	Escribir "Ingrese la posicion a actualizar (1 a ", cantidad, "):"
	Leer pos
	Si pos >= 1 Y pos <= cantidad Entonces
		Si Area[pos] <> 0 Entonces
			Escribir "Ingrese el nuevo lado 1:"
			Leer lado1
			Escribir "Ingrese el nuevo lado 2"
			Leer lado2
			Area[pos] <- lado1 * lado2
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

Algoritmo AreaRectangulo_Arreglos
    Definir cantidad, op, i, pos Como Entero
    Definir lado1, lado2 Como Real
    
    Escribir "Ingrese la cantidad de rectangulos que desea almacenar"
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
            1: // CREAR
				crear(area, cantidad)
            2: // LEER
				mostrarv(area, cantidad)
            3: // ACTUALIZAR
				actualizar(area, cantidad)
            4: // ELIMINAR
				eliminar(area, cantidad)
            5: // SALIR
                Escribir "Saliendo del programa..."
				
            De Otro Modo:
                Escribir "Opcion invalida, intente de nuevo"
        FinSegun
    Hasta Que opcion = 5
FinAlgoritmo