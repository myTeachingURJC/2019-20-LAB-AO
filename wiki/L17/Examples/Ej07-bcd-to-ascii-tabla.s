#-- Ejemplo de prueba de la funcion BCD_to_ascii(dig)
#-- Impresion de la tabla de conversion BCD-ASCII
 
#-- Para las pruebas se usan las llamadas al sistema operativo
#-- para imprimir numeros enteros y caracteres

	.include "so.h"
	
	.text
	
	#-- Tabla a crear
	#-- BCD (dec.)    Caracter ASCII
	#--   0              '0'
	#--   1              '1'
	#--   ...            ...
	#--   9              '9'
	#--   10             'A'
	#--   ...            ...
	#--   15             'F'
	
	#-- Contador de numeros
	li s0, 0
	
    #-- Imprimir cabecera de la tabla
    PRINT_STRINGI("BCD  Caracter\n")
    PRINT_STRINGI("---  --------\n")
    
loop:
	#-- Imprimir num como entero
	PRINT_INTR(s0)
	
	#-- Separacion
	PRINT_STRINGI("\t")
	
	#-- Convertir el numero a caracter
	mv a0, s0
	jal BCD_to_ascii
	
	#-- Imprimir num como caracter
	mv t1, a0
	PRINT_CHARR(t1)
	PRINT_CHARI('\n')
	
	#-- Incrementar numero
	addi s0, s0, 1
	
	#-- Repetir mientras num < 16
	li t2, 16
	blt s0, t2, loop

	#-- Terminar
	EXIT
	
	
