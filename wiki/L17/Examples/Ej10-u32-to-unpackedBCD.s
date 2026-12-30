#-- Ejemplo de prueba de la funcion u32-to-unpackedBCD()
#-- Imprimir tres números en la consola: 
#-- 2026 en decimal
#-- 0xAA (en binario)
#-- 0xCAFEBACA en hexadecimal

	.include "so.h"
	.include "bcd.h"
	.include "stack.h"
	
	.eqv MAX_STR 255
	
	.data
	
	#-- Buffer para numero bcd desempaquetado
buffer_bcd: .space MAX_BCD_BUFFER

    #-- Buffer para cadena
buffer_str: .space MAX_STR
	
	.text
	
	#-------- Convertir numero a BCD (decimal)
	la a0, buffer_bcd
	li a1, 8                 #-- Tamaño en digitos bcd
	li a2, 2026              #-- Numero a convertir
	li a3, 10                #-- Base
	jal u32_to_unpackedBCD
	
	# -- Convertir BCD a cadena
	la a0, buffer_str
	la a1, buffer_bcd
	jal unpackedBCD_to_string
	
	# -- Imprimir la cadena resultante
	PRINT_STRINGL(buffer_str)
	PRINT_CHARI('\n')
	
	#------- Convertir otro numero a BCD (binario)
	la a0, buffer_bcd
	li a1, 32                 #-- Tamaño en digitos bcd
	li a2, 0xAA               #-- Numero a convertir
	li a3, 2                  #-- Base
	jal u32_to_unpackedBCD
	
	# -- Convertir BCD a cadena
	la a0, buffer_str
	la a1, buffer_bcd
	jal unpackedBCD_to_string
	
	# -- Imprimir la cadena resultante
	PRINT_STRINGL(buffer_str)
	PRINT_CHARI('\n')
	
	#------- Convertir otro numero a BCD (hexadecimal)
	la a0, buffer_bcd
	li a1, 8                 #-- Tamaño en digitos bcd
	li a2, 0xCAFEBACA        #-- Numero a convertir
	li a3, 16                  #-- Base
	jal u32_to_unpackedBCD
	
	# -- Convertir BCD a cadena
	la a0, buffer_str
	la a1, buffer_bcd
	jal unpackedBCD_to_string
	
	# -- Imprimir la cadena resultante
	PRINT_STRINGL(buffer_str)
	PRINT_CHARI('\n')
	
	
	#-- Terminar
	EXIT
	


	