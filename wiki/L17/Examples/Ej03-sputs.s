# --
# -- Ejemplo de uso de la funcion sputs_char()
# -- Imprimir en memoria la palabra "HOLA", caracter a caracter

	.include "so.h"
	.include "stdio.h"

	# -- Tamaño maximo del buffer
	.eqv MAX_BUFFER 255

	.data

	# -- Buffer donde realizar las impresiones
buffer:  .space MAX_BUFFER


	.text
	
	#-- s0: Puntero al buffer de impresion
	la s0, buffer
	
	#-- Imprimir caracteres en el buffer
	mv a0, s0
	li a1, 'H'
	jal sputs_char
	
	li a1, 'O'
	jal sputs_char
	
	li a1, 'L'
	jal sputs_char
	
	li a1, 'A'
	jal sputs_char
	
	# -- Imprimir el buffer
	mv a0, s0
	jal puts
	
	#-- Terminar
	EXIT
	
	
	