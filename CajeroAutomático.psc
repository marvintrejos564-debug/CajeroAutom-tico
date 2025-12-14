Algoritmo CajeroAutomatico
	//Definición de variables
	Definir opcionMoneda, i, cantidadBilletes Como Entero
	Definir montoRetiro, resto Como Entero
	Definir billetes Como Entero
	Definir hayError Como Logico
	
	//configuración de villetes
	Dimension billetesCordobas[6]
	billetesCordobas[1] <- 1000
	billetesCordobas[2] <- 500
	billetesCordobas[3] <- 200
	billetesCordobas[4] <- 100
	billetesCordobas[5] <- 20
	billetesCordobas[6] <- 10
	
	Dimension billetesDolares[5]
	billetesDolares[1] <- 100
	billetesDolares[2] <- 50
	billetesDolares[3] <- 20
	billetesDolares[4] <- 10
	billetesDolares[5] <- 1
	//Bucle principal
	Repetir
		Limpiar Pantalla
		Escribir "=================================="
		Escribir "  CAJERO AUTOMÁTICO - BIENVENIDO  "
		Escribir "=================================="
		Escribir "Seleccione la moneda para el retiro:"
		Escribir "1. Córdobas (c$)"
		Escribir "2. Dólares ($)"
		Escribir "3. Salir"
		Escribir "================================="
		Leer opcionMoneda;
		
		
		si opcionMoneda =1 O opcionMoneda =2 Entonces
			Escribir "Ingrese la cantidad a retirar (solo números enteros):"
			Leer montoRetiro;
			
			hayError <- Falso
			
			si montoRetiro <= 0 Entonces
				Escribir "Error: la cantidad debe ser mayor a 0."
				hayError <- Verdadero
			FinSi
			
			si opcionMoneda = 1 Y (montoRetiro MOD 10 <> 0 )Entonces
				Escribir "Error: En Córdobas solo dispensamos billetes de 10 en adelante."
				Escribir "Por favor ingrese un monto múltiplo de 10 (ej: 150, 320)."
				hayError <- Verdadero
			FinSi
			
			//cálculo de Billetes
			si no hayError Entonces
				resto <- montoRetiro
				Escribir "================================="
				Escribir "Desglose de billetes a entrgar:"
				Escribir "================================="
				
				
				si opcionMoneda = 1 Entonces
					Para i <- 1 Hasta 6 Hacer
						cantidadBilletes <- trunc(resto / billetesCordobas[i])
						si cantidadBilletes > 0 Entonces
							Escribir cantidadBilletes, "billetes C$", billetesCordobas[i];
							resto <- resto MOD billetesCordobas[i]
						FinSi
					FinPara
					
				SiNo
					
					Para i <- 1 Hasta 5 Hacer
					 cantidadBilletes <- trunc (resto / billetesDolares[i])
					 si cantidadBilletes > 0 Entonces
						   Escribir cantidadBilletes, "billetes $", billetesDolares[i];
							resto <- resto MOD billetesDolares[i]
					  FinSi
					FinPara
				FinSi
				
				Escribir "----------------------------"
				Escribir "Retiro exitoso. ¡Tome su dinero!"
			FinSi
			
			Escribir  ""
			Escribir "Presione una tecla para continuar..."
			Esperar Tecla
			
		FinSi
		
	Hasta Que opcionMoneda = 3
	
	Escribir "Gracias por usar nuestro cajero."
	
FinAlgoritmo
