Funcion crear(volumen Por Referencia, cantidad)
	Escribir "Ingrese la posicion donde desea guardar (1 a ", cantidad, "):"
	Leer pos
	Si pos >= 1 Y pos <= cantidad Entonces
		si volumen[pos] = 0 Entonces
			Escribir "Ingrese el radio de la base del cilindro:"
			Leer radio
			Escribir "Ingrese la altura del cilindro:"
			Leer altura
			volumen[pos] <- pi*(radio*radio)*altura
			Escribir "Volumen registrado correctamente en la posicion ", pos
		SiNo
			Escribir "Esta posicion ya tiene un dato registrado"
		FinSi
	SiNo
		Escribir "Posicion invalida"
	FinSi
FinFuncion

Funcion mostrarv(volumen Por Referencia, cantidad)
	Escribir "Listado de volumenes registrados:"
	Para i <- 1 Hasta cantidad Con Paso 1 Hacer
		Escribir "Posicion ", i, ": ", volumen[i]
	FinPara
FinFuncion

Funcion actualizar(volumen Por Referencia, cantidad)
	Escribir "Ingrese la posicion a actualizar (1 a ", cantidad, "):"
	Leer pos
	Si pos >= 1 Y pos <= cantidad Entonces
		Si volumen[pos] <> 0 Entonces
			Escribir "Ingrese el nuevo radio de la base del cilindro:"
			Leer radio
			Escribir "Ingrese la nueva altura del cilindro:"
			Leer altura
			volumen[pos] <- pi*(radio*radio)*altura
			Escribir "Volumen actualizado correctamente"
		SiNo
			Escribir "No hay ningun dato para actualizar"
		FinSi
	SiNo
		Escribir "Posicion invalida"
	FinSi
FinFuncion

Funcion eliminar(volumen Por Referencia, cantidad)
	Escribir "Ingrese la posicion a eliminar (1 a ", cantidad, "):"
	Leer pos
	Si pos >= 1 Y pos <= cantidad Entonces
		Si volumen[pos] <> 0 Entonces
			volumen[pos] <- 0
			Escribir "Volumen eliminado correctamente"
		SiNo
			Escribir "La posicion ya se encuentra vacia"
		FinSi
	SiNo
		Escribir "Posicion invalida"
	FinSi
FinFuncion

Algoritmo VolumenCilindro_Arreglos
    Definir cantidad, op, i, pos Como Entero
    Definir altura, radio Como Real
    
    Escribir "Ingrese la cantidad de cilindros que desea almacenar"
    Leer cantidad
    Dimensionar volumen[cantidad]
    
    Para i <- 1 Hasta cantidad Con Paso 1 Hacer
        volumen[i] <- 0
    FinPara
    
    Repetir
        Escribir "  ============================"
        Escribir "||       MENU - VOLUMEN      ||"
        Escribir "|| 1. Ingresar un dato       ||"
        Escribir "|| 2. Leer/Mostrar           ||"
        Escribir "|| 3. Actualizar un volumen  ||"
        Escribir "|| 4. Eliminar un volumen    ||"
        Escribir "|| 5. Salir                  ||"
        Escribir "  ============================"
        Escribir "Seleccione una opcion:"
        Leer op
        
        Segun op Hacer
			Caso 1: 
				crear(volumen, cantidad)
			Caso 2: 
				mostrarv(volumen, cantidad)
			Caso 3: 
				actualizar(volumen, cantidad)
			Caso 4: 
				eliminar(volumen, cantidad)
			Caso 5: 
                Escribir "Saliendo del programa..."
            De Otro Modo:
                Escribir "Opcion invalida, intente de nuevo"
        FinSegun
    Hasta Que op = 5
FinAlgoritmo
