#------------------------------------------------------------
#-- MODULO BCD: Funciones para trabajar con números en BCD
#------------------------------------------------------------

	.include "stack.h"
	.include "bcd.h"

	.data
buffer_bcd:  .space MAX_BCD_BUFFER

	.text

#------------ BCD_to_ascii(dig) --------------------------------------
BCD_to_ascii:
	#-----------------------------------------------------------------------
	#-- BCD_to_ASCII(dig): Convertir un digito BCD a su representacion ASCII
	#--
	#-- ENTRADA:
	#--   - a0 (dig): Digito BCD a convertir (4 bits)
	#-- SALIDA:
	#--   - a0: Caracter ASCII correspondiente al digito BCD
	#-----------------------------------------------------------------------
	#-- Si el digito es menor o igual a 9, se convierte sumando '0'
	#-- Si el digito es mayor que 9, se convierte sumando 'A' - 10
	#-- BCD_to_ASCII(0) = '0'
	#-- BCD_to_ASCII(1) = '1'
	#-- ...
	#-- BCD_to_ASCII(9) = '9'
	#-- BCD_to_ASCII(10) = 'A'
	#-- BCD_to_ASCII(11) = 'B'
	#-- ...
	#-- BCD_to_ASCII(15) = 'F'
	.global BCD_to_ascii

    #-- Poner a 0 todos los bits salvo los 4 de menor peso
    andi a0, a0, 0xF

	li t0, 10
	blt a0, t0, _BCD_to_ASCII_digit

	#-- Es mayor que 9, convertir a letra mayuscula
	addi a0, a0, 0x37  #-- 0x37 = 'A' - 10
	j BCD_to_ASCII_end

 _BCD_to_ASCII_digit:
	#-- Es menor o igual a 9, convertir a numero
	addi a0, a0, '0'

 BCD_to_ASCII_end:
	ret	

#--------------------------------------------------------------------

#------------ unpackedBCD_to_string(buffer_str, buffer_bcd) ----------
unpackedBCD_to_string:
	#-----------------------------------------------------------------------
	#-- unpackedBCD_to_string(buffer_str, buffer_bcd)
	#--
	#-- ENTRADA:
	#--   -a0 (buffer_str): Puntero al buffer donde escribir el numero
	#--                     como una cadena de caracteres
	#--   -a1 (buffer_str): Puntero al buffer donde se encuentra el BCD
	#--                     desempaquetado escribir el numero
    #--                     como una cadena de caracteres
	#-- SALIDAS: 
	#--   -a0: Puntero al final de la cadena
	#--        Esto permite encadenar varias llamadas a la funcion para
	#--        imprimir en la cadena BCDs concatenados
	#------------------------------------------------------------------------
    .global unpackedBCD_to_string
    
    	STACK16
	PUSH2(s0, s1)
	
	#-- s0: Puntero a buffer de la cadena
	mv s0, a0
	
	#-- s1: Puntero a buffer_bcd
	mv s1, a1
	
 unpackedBCD_to_string_loop:
	#-- Leer digito BCD desempaquetado
	lb t1, 0(s1)
	
	#-- Comprobar si se ha llegado al final
	li t2, UNPACKED_BCD_END
	beq t1, t2, unpackedBCD_to_string_end
	
	#-- Convertir digito BCD desempaquetado a ascii
	mv a0, t1
	jal BCD_to_ascii
	
	#-- Guardarlo en la cadena
	sb a0, 0(s0)
	
	#-- Apuntar a las siguientes posiciones
	addi s0, s0, 1
	addi s1, s1, 1
	
	#-- Repetir
	j unpackedBCD_to_string_loop
	
	
 unpackedBCD_to_string_end:
	#-- Escribir el terminador de la cadena
	sb zero, 0(s0)
	
	#-- Devolver la direccion de terminacion de la cadena
	mv a0, s0
		
	POP2(s0, s1)
	UNSTACK16
	ret
#--------------------------------------------------------------------

#------------ unpackedBCD_skip_leading_0s() -------------------------
unpackedBCD_skip_leading_0s:
    #--------------------------------------------------
    #-- unpackedBCD_skip_leading_0s(buffer_bcd)
    #--
    #-- ENTRADAS:
    #--   -a0: Puntero al numero BCD desempaquetado
    #-- SALIDAS:
    #--   -a0: Puntero al primer digito distinto a 0
    #--    (salvo si el numero entero es 0, en cuyo
    #--     caso se apunta al último 0)
    #--------------------------------------------------
    .global unpackedBCD_skip_leading_0s
	
	#-- Bucle principal
 unpackedBCD_skip_leading_0s_loop:
	
	#-- Leer digito bcd
	lb t0, 0(a0)

	#-- Si digito es distinto de 0, terminar
	bne t0, zero, unpackedBCD_skip_leading_0s_next
	
	#-- El digito es 0, incrementar puntero
	addi a0, a0, 1
	
	#-- Repetir
	j unpackedBCD_skip_leading_0s_loop
	
  unpackedBCD_skip_leading_0s_next:
  
    #-- Si el caracter actual es UNPACKED_BCD_END significa
    #-- que el numero es 0, y por tanto hay que decrementar a0 
    #-- para apuntar al digito 0 anterior
    li t1, UNPACKED_BCD_END
    bne t0, t1, unpackedBCD_skip_leading_0s_end
    
    #-- Todos los digitos son 0s
    addi a0, a0, -1
  
  
  unpackedBCD_skip_leading_0s_end:
  	#-- Devolver el puntero actualizado en a0
	ret
#--------------------------------------------------------------------
	
#------------ u32_to_unpackedBCD() ----------------------------------
u32_to_unpackedBCD:
	#----------------------------------------------------
	#-- u32_to_unpackedBCD(buffer_bcd, size, num, base)
	#--   Convertir un entero sin signo de 32 bits a 
	#--   BCD desempaquetado
	#--
	#-- ENTRADAS:
	#--  a0 (buffer_bcd): Buffer donde escribir el numero
	#--      en BCD desempaquetado
	#--  a1 (size): Tamaño en digitos bcd del numero a mostrar
	#--  a2 (num): Numero a convertir a BCD
	#--  a3 (base): Base en la que representar el numero
	#--
	#-----------------------------------------------------
	.global u32_to_unpackedBCD
	
	STACK16
	
	#-- Guardar los registros estáticos usados
	PUSH3(s0, s1, s2)
	
	#-- s0: Puntero al buffer BCD
	mv s0, a0
	
	#-- s1: Puntero al INICIO del buffer BCD
	mv s1, s0
	
	#-- s2: Base
	mv s2, a3
	
	#--- Se calculan los dígitos del número comenzando por el de
	#--  menor peso (por la derecha), y se colocan empezando
	#--  desde el final del buffer hacia adelante
	
	#-- 1. Apuntar al final del buffer: buffer = buffer + size
	add s0, s0, a1
	
	#-- 2. Escribir el byte fin de BCD
	li t0, UNPACKED_BCD_END
	sb t0, 0(s0)
	
	#-- Dejamos en a0 el numero (num)
	mv a0, a2
	
	#--- Bucle principal
 u32_to_unpackedBCD_loop:	
	
	#-- 3. Apuntar a la siguiete posicion libre
	addi s0, s0, -1
	
	#-- si puntero actual < puntero_inicial, terminamos para
	#-- no desbordar el buffer por el inicio
	blt s0, s1, u32_to_unpackedBCD_next
	
	#-- 4. Calcular (num, dig) = _div(num, base)
	#-- a0 contiene num
	mv a1, s2  #-- Base
	jal _div
	
	#-- a0 contiene el nuevo numero: num = num / base
	
	#-- 5. Escribir el didigto actual
	#-- El digito esta en a1
	sb a1, 0(s0)
	
	#-- Repetir mientra num > 0
	bgt a0,zero, u32_to_unpackedBCD_loop
	
 u32_to_unpackedBCD_next:
 	
 	#-- Rellenar con 0s a la izquierda, mientras
 	#-- quede espacio
 	ble s0, s1, u32_to_unpackedBCD_end 

	#-- Mover a siguiente posicion
	addi s0, s0, -1
	
	#-- Almacenar un 0
	sb zero, 0(s0)
	
	#-- Repetir
	j u32_to_unpackedBCD_next	


 u32_to_unpackedBCD_end:

	#-- Recuperar los registros estáticos
	POP3(s0, s1, s2)
	UNSTACK16
	
	ret
#--------------------------------------------------------------------

#------------ BCD_get_digit_size(base) -----------------------
BCD_get_digit_size:
  #-----------------------------------------------------------------------
  #-- BCD_get_digit_size(base): 
  #--    Obtener el tamaño en bits de un digito BCD
  #-- 
  #-- ENTRADA:
  #--   - a0 (base): Base (2-16)
  #-- SALIDA:
  #--   - a0: Tamaño en bits del digito BCD
  #-----------------------------------------------------------------------
  #-- BCD_get_digit_size(2) = 1
  #-- BCD_get_digit_size(3) = 2
  #-- BCD_get_digit_size(4) = 2
  #-- BCD_get_digit_size(5) = 3
  #-- BCD_get_digit_size(6) = 3
  #-- BCD_get_digit_size(7) = 3
  #-- BCD_get_digit_size(8) = 3
  #-- BCD_get_digit_size(9) = 4
  #-- ...
  #-- BCD_get_digit_size(16) = 4
  .global BCD_get_digit_size

	.text

	#-- Poner a 0 los bits de mayor peso. Solo se dejan como estan los
	#-- 5 bits de menor peso
	andi a0, a0, 0x1F

	#-- t0: salida: Tamaño en bits
	#-- Por defecto, t0 = 4
	li t0, 4

	#-- Si base > 8, --> n = 4
    li t1, 8
	bgt a0, t1, BCD_get_digit_size_end

	#-- Si base > 4 --> n = 3
	li t0, 3  # n
	li t1, 4
	bgt a0, t1, BCD_get_digit_size_end

	#-- Si base > 2 --> n = 2
	li t0, 2  # n
	li t1, 2
	bgt a0, t1, BCD_get_digit_size_end

	#-- En el resto de casos, n = 1
	li t0, 1

  BCD_get_digit_size_end:
	#-- Actualizar salida
    mv a0, t0
	ret

#-------------------------------------------------------------


#------------------------------------------------------
#-- Funciones anteriores, pendientes de clasificar 

#------------ BCD_get_digit_size(base) -----------------------
BCD_get_digit_size2:
  #-----------------------------------------------------------------------
  #-- BCD_get_digit_size(base): 
  #--    Obtener el tamaño en bits de un digito BCD
  #-- 
  #-- ENTRADA:
  #--   - a0 (base): Base de impresion (2, 4, 8, 16)
  #-- SALIDA:
  #--   - a0: Tamaño en bits del digito BCD
  #-----------------------------------------------------------------------
  #-- BCD_get_digit_size(2) = 1
  #-- BCD_get_digit_size(4) = 2
  #-- BCD_get_digit_size(8) = 3
  #-- BCD_get_digit_size(16) = 4
  #-- BCD_get_digit_size(resto) = 0
  .global BCD_get_digit_size2

     #-- Tabla de conversion
	 #-- | Base   | Tamaño |
	 #-- |--------|--------|
	 #-- | 2      | 1      |
	 #-- | 4      | 2      |
	 #-- | 8      | 3      |
	 #-- | 16     | 4      |	

	 #-- Si dividimos la base entre 2, la tabla queda asi:
	 #-- | Base/2 | Tamaño |
	 #-- |--------|--------|
	 #-- | 1      | 1      |
	 #-- | 2      | 2      |
	 #-- | 4      | 3      |
	 #-- | 8      | 4      |

	 #-- Tabla de 9 posiciones:
	 #-- | Pos | Base/2 | Tamaño |
	 #-- |-----|--------|--------|
	 #-- | 0   | x      | 0      |
	 #-- | 1   | 1      | 1      |
	 #-- | 2   | 2      | 2      |
	 #-- | 3   | x      | 0      |
	 #-- | 4   | 4      | 3      |
	 #-- | 5   | x      | 0      |
	 #-- | 6   | x      | 0      |
	 #-- | 7   | x      | 0      |
	 #-- | 8   | 8      | 4      |

	.data
  _digit_size_table:
    #-- Pos: 0, 1, 2, 3, 4, 5, 6, 7, 8
	   .byte 0, 1, 2, 0, 3, 0, 0, 0, 4
	.text

	#-- Dividir la base entre 2
	srli a0, a0, 1

	#-- Si base < 9, Leer valor de la tabla
	li t0, 9
	blt a0, t0, _get_from_table

	#-- Es mayor a 8, devolver 0
	li t1, 0
	j BCD_get_digit_size_end2

	#-- Leer el valor de la tabla
  _get_from_table:

	#-- Obtener la direccion base
	la t0, _digit_size_table

	#-- Dir = base + offset (a0)
	add t0, t0, a0

	#-- Leer el valor de la tabla
	lbu t1, 0(t0)

  BCD_get_digit_size_end2:
    mv a0, t1
	ret

#-------------------------------------------------------------