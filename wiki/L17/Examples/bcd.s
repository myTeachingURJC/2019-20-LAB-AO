#------------------------------------------------------------
#-- MODULO BCD: Funciones para trabajar con números en BCD
#------------------------------------------------------------

	.include "stack.h"
	.include "bcd.h"

	.text

#------------ BCD_to_ascii(dig) -------------------------------------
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

#------------ unpackedBCD_to_string(buffer_str, buffer_bcd) ---------
unpackedBCD_to_string:
	#-----------------------------------------------------------------------
	#-- unpackedBCD_to_string(buffer_str, buffer_bcd): Convertir un numero
	#-      BCD desempaquetado en una cadenas de caracteres ASCII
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

#------------ unpackedBCD_skip_leading_0s(buffer_bcd) ---------------
unpackedBCD_skip_leading_0s:
    #--------------------------------------------------
    #-- unpackedBCD_skip_leading_0s(buffer_bcd): Saltar todos los 0s
	#--   a la izquierda de un BCD desempaquetado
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
	
#------------ u32_to_unpackedBCD(buffer_bcd, size, num, base) -------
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
	
	#-- 5. Escribir el digito actual
	#-- El digito esta en a1
	sb a1, 0(s0)
	
	#-- 6. Repetir mientra num > 0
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

#------------ BCD_get_max_digits(base) -----------------------
BCD_get_max_digits:
  #-----------------------------------------------------------------------
  #-- BCD_get_max_digits(base): 
  #--    Obtener el numero maximo de digitos para representar un 
  #--    numero de 32 bits en la base dada
  #-- 
  #-- ENTRADA:
  #--   - a0 (base): Base (2-16)
  #-- SALIDA:
  #--   - a0: Numero maximo de digitos BCD
  #-----------------------------------------------------------------------
  #-- BCD_get_max_digits(0) = 32  Valor invalido
  #-- BCD_get_max_digits(1) = 32  Valor invalido
  #-- BCD_get_max_digits(2) = 32
  #-- BCD_get_max_digits(3) = 21
  #-- BCD_get_max_digits(4) = 16
  #-- BCD_get_max_digits(5) = 14
  #-- BCD_get_max_digits(6) = 13
  #-- BCD_get_max_digits(7) = 12
  #-- BCD_get_max_digits(8) = 11
  #-- BCD_get_max_digits(9) = 11
  #-- BCD_get_max_digits(10) = 10
  #-- BCD_get_max_digits(11) = 10
  #-- BCD_get_max_digits(12) = 9
  #-- BCD_get_max_digits(13) = 9
  #-- BCD_get_max_digits(14) = 9
  #-- BCD_get_max_digits(15) = 9
  #-- BCD_get_max_digits(16) = 8 
  .global BCD_get_max_digits

	#----- Tabla en memoria
	.data
 BCD_get_digit_size_table:

	#--    0   1   2  3   4   5   6    7  8    9  10
	.byte 32, 32, 32, 21, 16, 14, 13, 12, 11, 11, 10

	#--   11  12  13  14  15  16
    .byte 10, 9,  9,  9,  9,  8

	.text

	#-- Poner a 0 los bits de mayor peso. Solo se dejan como estan los
	#-- 5 bits de menor peso
	andi a0, a0, 0x1F

	#-- t0: Direccion base de la tabla
	la t0, BCD_get_digit_size_table

	#-- Sumar el offset
	add t0, t0, a0

	#-- Leer valor de la tabla y devolverlo
	lb a0, 0(t0)

	ret
#-------------------------------------------------------------





#------------------------------------------------------
#-- Funciones anteriores, pendientes de clasificar 


#------------ BCD_get_mask(size) ------------------------------------
BCD_get_mask:
	#---------------------------------------------
	#-- BCD_get_mask(size)
	#--
	#--   Obtener una mascara de size bits
	#--
	#-- BCD_get_mask(1) = 0x0000_0001
	#-- BCD_get_mask(2) = 0x0000_0011
	#-- BCD_get_mask(3) = 0x0000_0111
	#-- BCD_get_mask(4) = 0x0000_1111
	#--
	#--- ENTRADAS:
	#--   -a0 (size): Tamaño en bits
	#--     -1: Digito binario
	#--     -2: Digito cuaternario
	#--     -3: Digito octal
	#--     -4: Digito decimal/hexa
	#--
	#--  SALIDA:
	#--   - (a0) Mascara
	#---------------------------------------------
	.global BCD_get_mask			
	

	#-- Limitar el tamaño: Si es menor a 5, OK
	#-- En caso contrario recortar a 4
	li t0, 5
	blt a0, t0, BCD_get_mask_ok
	
	#-- Es mayor a 4, recortar
	li a0, 4
	
  BCD_get_mask_ok:

	#-- Valor inicial de la mascara
	li t0, -1  #-- t0 = 0xFFFF_FFFF
	
	#-- Desplazar tantos bits a la izquierda como indique size
	sll t0, t0, a0
	
	#-- Negar los bits para obtener la mascara final
	xori a0, t0, -1

	ret									
#----------------------------------------- 

#------------ BCD_get_number_of_digits(num_size, dig_size) ---
BCD_get_number_of_digits:
  #-----------------------------------------------------------------------
  #-- BCD_get_number_of_digits(num_size, dig_size): 
  #--    Obtener el numero de digitos BCD que se necesitan para representar
  #--    un numero de tamaño num_size con digitos de tamaño dig_size
  #-- 
  #-- ENTRADA:
  #--   - a0 (num_size): Tamaño del numero en bits (8, 16, 32)
  #--   - a1 (dig_size): Tamaño en bits del digito BCD
  #-- SALIDA:
  #--   - a0 (ndig): Numero de digitos BCD necesarios
  #-----------------------------------------------------------------------
  #-- Se calcula haciendo la operacion: ndig = num_size / dig_size
  #-- Pero lo implementamos con restas sucesivas para no usar la division
  #-- BCD_get_number_of_digits(4, 1) = 4
  #-- BCD_get_number_of_digits(4, 2) = 2
  #-- BCD_get_number_of_digits(4, 3) = 2
  #-- BCD_get_number_of_digits(4, 4) = 1
  #-- BCD_get_number_of_digits(8, 1) = 8
  #-- BCD_get_number_of_digits(8, 2) = 4
  #-- BCD_get_number_of_digits(8, 3) = 3
  #-- BCD_get_number_of_digits(8, 4) = 2
  #-- BCD_get_number_of_digits(16, 1) = 16
  #-- BCD_get_number_of_digits(16, 2) = 8
  #-- BCD_get_number_of_digits(16, 3) = 6
  #-- BCD_get_number_of_digits(16, 4) = 4
  #-- BCD_get_number_of_digits(32, 1) = 32
  #-- BCD_get_number_of_digits(32, 2) = 16
  #-- BCD_get_number_of_digits(32, 3) = 11
  #-- BCD_get_number_of_digits(32, 4) = 8
  .global BCD_get_number_of_digits
	
	#-- t0: ndig. Inicialmente 0
	li t0, 0

	#-- Bucle del algoritmo de restas sucesivas
 _BCD_get_number_of_digits_loop:

	#-- Si num_size < dig_size, terminar
	blt a0, a1, _BCD_get_number_of_digits_end

	#-- num_size = num_size - dig_size
	sub a0, a0, a1

	#-- Incrementar ndig
	addi t0, t0, 1

	#-- Repetir
	j _BCD_get_number_of_digits_loop

  _BCD_get_number_of_digits_end:

	#-- Si el resto es 0, terminamos
	beq a0, zero, _BCD_get_number_of_digits_end2

	#-- Si el resto no es 0, necesitamos un digito mas
	addi t0, t0, 1

  _BCD_get_number_of_digits_end2:
	mv a0, t0 #-- Devolver ndig

	ret

#-------------------------------------------------------------

#------------ BCD_get_digit_pos(ndig, size) -------------------
BCD_get_digit_pos:
	#-------------------------------------------------------------
	#-- BCD_get_digit_pos(ndig, size)
	#--
	#--  Obtener la posicion del digito BCD de tamaño size
	#--
	#-- ENTRADAS:
	#--   -a0 (ndig): Numero del digito a extraer (0-31)
	#--   -a1 (size): Tamaño/tipo de digito:
	#-- SALIDA:
	#--   -a0 (pos) Posicion del digito dentro (0-31)
	#--------------------------------------------------------------
	.global BCD_get_digit_pos

	#-- La implementacion rapida es multiplicar ndig por size
	#-- return ndig * size

	#-- Pero lo implementamos con sumas porque no disponemos
	#-- de la multiplicacion
	#-- pos = ndig + ndig + ... (size veces)

	#-- resultado parcial
	li t0, 0

	#-- Repetir size veces
  BCD_get_digit_pos_loop:

	#-- ¿Tamaño 0?
	beq a1, zero, BCD_get_digit_pos_end

	#-- Realizar la suma parcial
	add t0, t0, a0

	#-- Decrementar el tamaño
	addi a1, a1, -1

	#-- Repetir
	j BCD_get_digit_pos_loop

  BCD_get_digit_pos_end:
    #-- Devolver la posicion
	mv a0, t0
	ret
#--------------------------------------------------------------

#------------ BCD_get_digit(value, ndig, dig_size) ------------
BCD_get_digit:
	#------------------------------------------------------------------------
	#-- BCD_get_digit(value, ndig, dig_size)
	#--
	#--  Obtener el digito BCD numero ndig dentro del valor value, cuyo 
	#--  tamaño en bits se indica con size
	#--
	#-- ENTRADAS:
	#--   -a0 (value): Valor del que se quieren extraer el digito (32-bits)
	#--   -a1 (ndig): Numero del digito a extraer (0-31)
	#--   -a2 (dig_size): Tamaño/tipo de digito:
	#--      1 : Se trata de un bit
	#--      2 : Se trata de un digito cuaternario (0-3)
	#--      3 : Se trata de un digito octal (0-7)
	#--      4 : Se trata de un digito decimal o hexadecimal (0-9, A-F)
	#-----------------------------------------------------------------------
	.global BCD_get_digit

	STACK32

	#-- Guardar los registros estaticos usados
	STACK32_PUSH4(s0, s1, s2, s3) 

	#-- Guardar los parametros
	mv s0, a0 #-- value
	mv s1, a1 #-- ndig
	mv s2, a2 #-- size

	#-- Paso 1: generar la máscara para extraer el digito
	#-- s4: Mascara
	mv a0, a2
	jal BCD_get_mask
	mv s3, a0

	#-- Paso 2: Obtener la posicion del digito
	#-- t0: Posicion del digito
	mv a0, s1
	mv a1, s2
	jal BCD_get_digit_pos
	mv t0, a0

	#-- Paso 3: Desplazar la mascara a la izquierda
	sll s3, s3, t0

	#-- Paso 4: Aplicar la mascara al valor original
	mv a0, s0
	and a0, a0, s3

	#-- Paso 5: Desplazar el resultado a la derecha para obtener el digito
	srl a0, a0, t0

	STACK32_POP4(s0, s1, s2, s3) #-- Recuperar los registros estaticos
	UNSTACK32
	ret

#--------------------------------------------------------------

#----------------- BCD_set_digit(value, ndig, bcd)
BCD_set_digit:
 #-----------------------------------------------------------------------
 #-- BCD_set_digit(value, ndig, bcd)  
 #--
 #-- Insertar el digito bcd (de 4 bits) en la posicion ndig de value
 #--
 #-- ENTRADAS:
 #--   -a0 (value): Valor inicial
 #--   -a1: (ndig) Numero de digito BCD donde insertar el nuevo valor (7-0)
 #--   -a2: (bcd) Valor bcd (4 bits)
 #--
 #-- SALIDA:
 #--   -a0: Nuevo valor actualizado
 #----------------------------------------------------------------------
 #-- Pruebas:
 #--   BCD_set_digit(0x0, 0, 0xA) --> 0x0000_000A
 #--   BCD_set_digit(0xFFFFFFFF, 0, 0xA) --> 0xFFFFFFFA
 #--   BCD_set_digit(0x00000000, 1, 0x5) --> 0x00000050
 #--   BCD_set_digit(0xCAFEBACA, 1, 0x5) --> 0xCAFEBA5A
 #--   BCD_set_digit(0x00000000, 2, 0xF) --> 0x00000F00
 #--   BCD_set_digit(0xDEADBEEF, 2, 0x0) --> 0xDEADB0EF
 #--   BCD_set_digit(0x00000000, 7, 0xC) --> 0xC0000000
 #--   BCD_set_digit(0xCAFEBACA, 7, 0xB) --> 0xBAFEBACA 
	.global BCD_set_digit

	#-- 1. t0: Mascara de 4 bits para acceder a campo BCD
	li t0, 0xF

	#-- 2. t1: Posicion del campo a actualizar
	#--    pos = ndig * 4  (pos = ndig << 2)
	slli t1, a1, 2

	#-- 3. t0: Mascara posicionada sobre el campo BCD a modificar
	#--   mask << pos
	sll t0, t0, t1

	#-- 4. t0: Máscara negada (para borrar campo BCD actual)
	xori t0, t0, -1  #-- t0 = not t0

	#-- 5. Borrar campo bcd: value = value and t0
	and a0, a0, t0

	#-- 6. Llevar el nuevo valor (bdd) a su posicion
	#--  bcd = bcd << pos
	sll a2, a2, t1

	#-- 7. Añadir el valor bcd: value = value | bcd
	or a0, a0, a2

	#-- Devolver el valor actualizado 
	ret
#-----------------------------------------------------------------------
