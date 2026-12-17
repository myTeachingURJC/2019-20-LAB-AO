	.include "so.h"
	.include "stdio.h"

	# -- Tamaño maximo del buffer
	.eqv MAX_BUFFER 255

	.data

	# -- Buffer donde realizar las impresiones
buffer:  .space MAX_BUFFER


	.text
	
	# -- Imprimir caracter en el buffer
	SPUTS_CHARI(buffer, 'H')
	
	#-- Imprimir resto de caracteres en el buffer
	SPUTS_CHARI('O')
	SPUTS_CHARI('L')
	SPUTS_CHARI('A')
	
	#-- Imprimir buffer en la consola
	PUTSL(buffer)
	
	#-- Terminar
	EXIT
	
	
