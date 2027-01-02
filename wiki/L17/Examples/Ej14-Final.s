#-- Ejemplo de imprimir números en diferentes bases, directamente
#-- en la consola

	.include "so.h"
	.include "stdio.h"

	#-- Numero a mostrar en las 4 bases
	.eqv NUM 0xCAFEBACA

	.data
msg1:  .string "* Dec: "
msg2:  .string "* Hex: "
msg3:  .string "* Oct: "
msg4:  .string "* Bin: "

    .text

	#-- Configurar la consola
	jal io_init

	#-- Imprimir numero en hexadecimal
	la a0, msg2
	jal puts
	
	li a0, NUM
	jal puts_hex32
	
	li a0, '\n'
	jal putchar

	#-- Imprimir numero en decimal
	la a0, msg1
	jal puts
	
	li a0, NUM
	jal puts_u32
	
	li a0, '\n'
	jal putchar
	
	#-- Imprimir numero en octal
	la a0, msg3
	jal puts
	
	li a0, NUM
	jal puts_oct32
	
	li a0, '\n'
	jal putchar
	
	#-- Imprimir numero en binario
	la a0, msg4
	jal puts
	
	li a0, NUM
	jal puts_bin32
	
	li a0, '\n'
	jal putchar 


    EXIT
