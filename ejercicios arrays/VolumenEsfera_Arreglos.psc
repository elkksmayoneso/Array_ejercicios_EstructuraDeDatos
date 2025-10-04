Funcion Crear (volumen Por Referencia, cantidad)
	Escribir "En que posicion desea guardar el dato? (1 a ", cantidad, "):"
	Leer pos
	Si pos >= 1 Y pos <= cantidad Entonces
		Escribir "Ingrese el radio de la esfera #" pos
		Leer radio
		volumen[pos] <- (4/3)*pi*(radio*radio*radio) 
		Escribir "Volumen registrado correctamente en la posicion #" pos
	SiNo
		Escribir "Posicion no valida"
	FinSi
FinFuncion

Funcion MostrarV (volumen Por Referencia, cantidad)
	Escribir "Listado de volumenes"
	Para i <- 1 Hasta cantidad Con Paso 1 Hacer
		Escribir "Volumen #", i, ": ", volumen[i]
	FinPara
FinFuncion

Funcion Actualizar (volumen Por Referencia, cantidad)
	Escribir "Ingrese la posicion a actualizar (1 a ", cantidad, "):"
	Leer pos
	Si pos >= 1 Y pos <= cantidad Entonces
		Escribir "Ingrese el nuevo radio"
		Leer radio
		volumen[pos] <- (4/3)*pi*(radio*radio*radio)
		Escribir "Volumen actualizado"
	SiNo
		Escribir "Posicion invalida"
	FinSi
FinFuncion

Funcion Eliminar (volumen Por Referencia, cantidad)
	Escribir "Ingrese la posicion a eliminar (1 a ", cantidad, "):"
	Leer pos
	Si pos >= 1 Y pos <= cantidad Entonces
		volumen[pos] <- 0
		Escribir "Volumen eliminado correctamente"
	SiNo
		Escribir "Posicion invalida"
	FinSi
FinFuncion

Algoritmo VolumenEsfera_Arreglos
	Definir radio, cantidad, op, pos Como Real
	Escribir "Digite la cantidad de esferas a las que les desea calcular el volumen"
	Leer cantidad
	Dimensionar volumen[cantidad]
	
	Para i <- 1 Hasta cantidad Con Paso 1 Hacer
        volumen[i] <- 0
    FinPara
	
	Repetir
		Escribir "  === VOLUMEN DE UNA ESFERA === "
		Escribir "|| 1. Ingresar Radio          ||"
		Escribir "|| 2. Mostrar Volumen(es)     ||"
		Escribir "|| 3. Actualizar Dato(s)      ||"
		Escribir "|| 4. Eliminar Volumen        ||"
		Escribir "|| 5. Salir.                  ||"
		Escribir "  ============================= "
		Leer op
		
		Segun op Hacer
			Caso 1:
				Crear(volumen, cantidad)
			Caso 2: 
				MostrarV(volumen, cantidad)
			Caso 3:
				Actualizar(volumen, cantidad)
			Caso 4:
				Eliminar(volumen, cantidad)
			Caso 5:
				Escribir "Saliendo..."
			De Otro Modo:
				Escribir "Opcion invalida, intentelo nuevamente"
		FinSegun
		
	Hasta Que op = 5
FinAlgoritmo
