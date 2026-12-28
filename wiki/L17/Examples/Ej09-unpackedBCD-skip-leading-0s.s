#-- Ejemplo de prueba de la funcion unpackedBCD-skip-leading-0s()
#-- Imprimir 3 numeros BCD desempaquetados sin los 0s de la izquierda

	.include "so.h"
	.include "bcd.h"
	.include "stack.h"
	
	#-- Tamaño maximo de la cadena
	.eqv MAX_STR 255
	
	.data
	
bcd1:  .byte 0, 0, 0, 0, UNPACKED_BCD_END
bcd2:  .byte 0, 0, 0, 0, 4, 5, UNPACKED_BCD_END
bcd3:  .byte 0xC, 0xA, 0xF, 0xE, UNPACKED_BCD_END


    #-- Cadena donde imprimir los numeros
buffer_str:  .space MAX_STR
	
	.text
	
	#-------- BCD 1
	#-- Eliminar los 0s izquierdos
	la a0, bcd1
	jal unpackedBCD_skip_leading_0s
	#-- a0: apunta al numero BCD sin 0s iniciales
	
	#-- Convertir numero a cadena, sin los 0s iniciales
	mv a1, a0
	la a0, buffer_str
	jal unpackedBCD_to_string
	
	# -- Imprimir la cadena resultante
	PRINT_STRINGL(buffer_str)
	PRINT_CHARI('\n')
	
	#-------- BCD 2
	la a0, bcd2
	jal unpackedBCD_skip_leading_0s
	
	mv a1, a0
	la a0, buffer_str
	jal unpackedBCD_to_string
	
	# -- Imprimir la cadena resultante
	PRINT_STRINGL(buffer_str)
	PRINT_CHARI('\n')
	
	#-------- BCD 3
	la a0, bcd3
	jal unpackedBCD_skip_leading_0s
	
	mv a1, a0
	la a0, buffer_str
	jal unpackedBCD_to_string
	
	# -- Imprimir la cadena resultante
	PRINT_STRINGL(buffer_str)
	PRINT_CHARI('\n')
	
	#-- Terminar
	EXIT
	
