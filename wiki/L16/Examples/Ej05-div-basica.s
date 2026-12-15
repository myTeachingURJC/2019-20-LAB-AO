# -- Probando la división básica
# -- Tabla de dividir el 10

	.include "so.h"
	.include "stdio.h"
	
	.text

    #-- Inicializar contador (n)
	li s0, 1
	
	PRINT_STRINGI("Dividiendo el 10\n")
	PRINT_STRINGI("----------------\n")
    
	
bucle:

    #-- dividir 10 / n
	li a0, 10
	mv a1, s0
	jal div_basic
	mv t0, a0  #-- Resultado
    mv t1, a1  #-- Resto
	
	PRINT_INTI(10)
	PRINT_STRINGI(" / ")
	PRINT_INTR(s0)
	PRINT_STRINGI(" = ")
	PRINT_INTR(t0)
    PRINT_STRINGI(" (")
    PRINT_INTR(t1)
    PRINT_STRINGI(")\n")
	
	#-- Si n==10, terminar
	li t0, 10
	beq s0, t0, fin
	
	#-- n = n + 1
	addi s0, s0, 1
	
	#-- Repetir
	j bucle
	
fin:  
    PRINT_CHARI('\n')
    EXIT

