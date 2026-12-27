#-- Ejemplo de prueba de la funcion unpackedBCD-to-string()
#-- Definir dos numeros en BCD desempaquetado, concatenarlos e imprimirlos
#-- en la consola

	.include "so.h"
	.include "bcd.h"
	.include "stack.h"
	
	#-- Tamaño maximo de la cadena
	.eqv MAX_STR 255
	
	.data
	
	    #-- Primer digito BCD desempaquetado
bcd1:  .byte 0, 1, 2, 3, 4, 5, 6, 7 , 8, 9,
       .byte 0xA, 0xB, 0xC, 0xD, 0xE, 0xF, UNPACKED_BCD_END
       
       #-- Segundo digito BCD desempaquetado
bcd2:  .byte 0x0, 0xC, 0xA, 0xF, 0xE, UNPACKED_BCD_END

       #-- Cadena donde imprimir los numeros
buffer_str:  .space MAX_STR
	
	.text
	
	#-- Convertir de BCD desempaquetado a Cadena
	la a0, buffer_str
	la a1, bcd1
	jal unpackedBCD_to_string
	
	#-- Concatenar otro BCD desempaquetado
	la a1, bcd2
	jal unpackedBCD_to_string
	
	# -- Imprimir la cadena resultante
	PRINT_STRINGL(buffer_str)
	
	#-- Terminar
	EXIT
	

	
