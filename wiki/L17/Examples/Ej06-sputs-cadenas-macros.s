	.include "so.h"
	.include "stdio.h"

	# -- Tamaño maximo del buffer
	.eqv MAX_BUFFER 255

	.data

	# -- Buffer donde realizar las impresiones
buffer:  .space MAX_BUFFER

	.text
	
	# -- Imprimir primer mensaje en el buffer
	SPUTSI(buffer, "Mensaje1-")
	
	# -- Imprimir mensaje 2
	SPUTSI("Mensaje2-")
	
	# -- Imprimir mensaje 3
	SPUTSI("Mensaje3\n")
	
	#-- Imprimir buffer en la consola
	PUTSL(buffer)
	
	#-- Terminar
	EXIT
	
	
