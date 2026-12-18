#-- Ejemplo de prueba de la funcion BCD_to_ascii(dig)
#-- Impresion de la tabla de conversion BCD-ASCII
 
	.include "so.h"
	.include "stdio.h"

	# -- Tamaño maximo del buffer
	.eqv MAX_BUFFER 255

	.data

	# -- Buffer donde realizar las impresiones
buffer:  .space MAX_BUFFER
msg1:    .string "Mensaje1-"
msg2:    .string "Mensaje2-"
msg3:    .string "Mensaje3\n"

	.text
	
	#-- Imprimir mensaje 1
	la a0, buffer
	la a1, msg1
	jal sputs
	
	#-- Concatenar Mensaje 2
	la a1, msg2
	jal sputs
	
	#-- Concatenar mensaje 3
	la a1, msg3
	jal sputs
	
	#-- Imprimir buffer en la consola
	la a0, buffer
	jal puts
	
	#-- Terminar
	EXIT
	
	
