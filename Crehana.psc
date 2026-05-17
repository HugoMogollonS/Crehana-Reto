Algoritmo Crehana
	
	// Entradas
	Escribir "Ingrese el progreso del curso (0-100):"
	Leer progreso
	Escribir "Ingrese la nota final (0-100):"
	Leer nota_final
	Escribir "Ingrese el numero de actividades pendientes:"
	Leer actividades_pendientes
	Escribir "El curso esta activo? (1=Si / 0=No):"
	Leer curso_activo
	
	// Validacion
	Si progreso < 0 O progreso > 100 Entonces
		Escribir "Error: progreso debe ser un numero entre 0 y 100."
	SiNo
		Si nota_final < 0 O nota_final > 100 Entonces
			Escribir "Error: nota_final debe ser un numero entre 0 y 100."
		SiNo
			Si actividades_pendientes < 0 Entonces
				Escribir "Error: actividades_pendientes debe ser un entero no negativo."
			SiNo
				// variables
				puede_certificarse <- Verdadero
				motivo_rechazo <- ""
				
				//Condiciones
				Si curso_activo = 0 Entonces
					puede_certificarse <- Falso
					motivo_rechazo <- motivo_rechazo + "El curso no esta activo. "
				FinSi
				
				Si progreso < 100 Entonces
					puede_certificarse <- Falso
					motivo_rechazo <- motivo_rechazo + "Progreso insuficiente. "
				FinSi
				
				Si nota_final < 70 Entonces
					puede_certificarse <- Falso
					motivo_rechazo <- motivo_rechazo + "Nota menor a 70. "
				FinSi
				
				Si actividades_pendientes > 0 Entonces
					puede_certificarse <- Falso
					motivo_rechazo <- motivo_rechazo + "Tienes actividades pendientes. "
				FinSi
				
				// Salida
				Si puede_certificarse = Verdadero Entonces
					Escribir "Felicitaciones! Su certificado ha sido emitido exitosamente."
				SiNo
					Escribir "No es posible emitir el certificado. Motivos: " + motivo_rechazo
				FinSi
				
			FinSi
		FinSi
	FinSi
	
FinAlgoritmo