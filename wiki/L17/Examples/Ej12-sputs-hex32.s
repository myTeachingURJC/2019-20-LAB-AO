#-- Ejemplo de prueba de la funcion sputs-hex32()
#-- Imprimir 5 numeros hexadecimales

	.include "so.h"
	.include "stdio.h"
	
	#-- Tamaño maximo del buffer
	.eqv MAX_STR 255
	
	.data
	
    #-- Buffer para cadena
buffer_str: .space MAX_STR
	
	.text
	
	#-- Imprimir primer numero
	la a0, buffer_str
	li a1, 0
	jal sputs_hex32
	
	SPUTS_CHARI('-')
	
	#-- Segundo numero
	li a1, 1
	jal sputs_hex32
	
	SPUTS_CHARI('-')
	
	#-- Tercer numero
	li a1, 0xA2
	jal sputs_hex32
	
	SPUTS_CHARI('-')
	
	#-- Cuarto numero
	li a1, 0xBACA
	jal sputs_hex32
	
	SPUTS_CHARI('-')
	
	#-- Quinto numero
	li a1, 0xBEBECAFE
	jal sputs_hex32
	
	SPUTSI("-tests....")	

	# -- Imprimir la cadena resultante
	PRINT_STRINGL(buffer_str)
	PRINT_CHARI('\n')
	
	
	#-- Terminar
	EXIT
	
	
