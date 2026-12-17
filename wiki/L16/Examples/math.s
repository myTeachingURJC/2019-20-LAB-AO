#----------------------------------------------------------
#-- Math. Biblioteca matematica
#----------------------------------------------------------
   .include "stack.h"

#----------- mul_basic(a,b) ----------
    .text
mul_basic:
 #----------------------------------------------------------------
 #-- mul_basic(a,b): Multiplicación de numeros enteros
 #--
 #--   * si --> Single Integer (32 bits)
 #--   * 3 --> Un total de 3 operandos: 2 entradas + resultado
 #--
 #--  ENTRADA:
 #--    - a0 (a): Operador 1
 #--    - a1 (b): Operador 2
 #--
 #--  SALIDA:
 #--    - a0: Resultado (truncado a 32 bits)
 #--
 #-- Algoritmo basico de multiplicacion
 #----------------------------------------------------------------
    .global mul_basic

    #-- Implementacion 1: Basado en la definicion de multiplicacion
    #-- a.b = b + b +...+ b (a veces) = a + a +...+ a + a (b veces)

    #-- De forma generica lo ponemos asi:
    #--  n: Numero de repeticiones
    #--  v: Valor a sumar
    #-- n.v = v + v + v + ... + v (n veces)

    #-- Como la multiplicacion es conmutativa, elegimos la expresión
    #-- en la que hay que realizar menos sumas
    #-- Usamos n como el min(a,b)

    #-- Algoritmo:
    #-- Si a < b, n = a, v = b
    blt a0, a1, caso1

    #-- else
    #-- caso 2:
    #-- t0 = n = b
    mv t0, a1
    #-- t1 = v = a
    mv t1, a0
    j mul_basic_cont

 caso1:
 
    #-- caso 1:
    #-- t0 = n = a
    mv t0, a0
    #-- t1 = v = b
    mv t1, a1

 mul_basic_cont:

    #-- Resultado parcial = 0
    li t2, 0

    #--- Bucle principal
 mul_basic_loop:

    #-- Si n es 0, hemos terminado
    beq t0, zero, mul_basic_end

    #-- resultado = resultado + v
    add t2, t2, t1

    #-- n = n - 1
    addi t0, t0, -1

    #-- Repetir
    j mul_basic_loop

 mul_basic_end:

    #-- Devolver resultado
    mv a0, t2
    ret
#------------------------------------

#----------- _mul(a,b) --------------
_mul:
 #-----------------------------------------------------
 #-- _mul(a,b): Multiplicacion de dos numeros enteros
 #--
 #-- ENTRADAS:
 #--  -a0 (a): Operando 1
 #--  -a1 (b): Operando 2
 #-----------------------------------------------------
    .global _mul

    #-- t0: Resultado parcial
    li t0, 0

    #-- t1: Contador de bits (tamaño de los operandos)
    li t1, 32

    #-- Bucle principal
 _mul_loop:

    #-- Si contador de bits es 0, terminar
    beq t1, zero, _mul_end

    #-- t2: bit 0 de operando b
    andi t2, a1, 1

    #-- Si el bit es 0, continuar con el algoritmo
    beq t2, zero, _mul_cont

    #-- El bit es 1: Actualizar el resultado parcial
    add t0, t0, a0

 _mul_cont:

    #-- Desplazar operando 1 un bit a la izquierda
    #-- a = a << 1
    slli a0, a0, 1

    #-- Desplazar operando 2 un bit a la derecha
    #-- b = b >> 1
    srli a1, a1, 1

    #-- Decrementar contador de bits
    addi t1, t1, -1

    #-- Repetir
    j _mul_loop

 _mul_end:
    #-- Devolver resultado
    mv a0, t0
    ret
#------------------------------------

#----------- div_basic(a,b) ---------
div_basic:
  #------------------------------------------------
  #-- div_basic(a,b):
  #--
  #--   Calcular la division entre enteros a / b
  #--
  #--  ENTRADAS:
  #--   -a0 (a): Dividendo
  #--   -a1 (b): Divisor
  #--
  #--  SALIDAS:
  #--   -a0: Resultado (cociente)
  #--   -a1: Resto
  #-------------------------------------------------
    .global div_basic


   #-- t0: Resultado parcial
   li  t0, 0

   #-- Si Dividendo es menor que divisor, hemos terminado
 _div_basic_loop:
	blt a0, a1, _div_basic_cont

	#-- Actualizar dividendo: Dividento = Dividendo - divisor
	sub a0, a0, a1
	
	#-- Incrementar resultado parcial
	addi t0, t0, 1
	
	#-- Siguiente iteracion
	j _div_basic_loop

 _div_basic_cont:

   # -- Resto esta en a0
   # -- Devolver resto
   mv a1, a0

   # -- Devolver resultado
   mv a0, t0

    ret
#------------------------------------

#----------- _div(a,b) --------------
_div:
 #-----------------------------------------------------
 #-- _div(a,b)
 #--
 #--   Dividir dos numeros enteros sin signo a / b
 #--
 #--  ENTRADAS:
 #--   -a0 (a): Dividendo
 #--   -a1 (b): Divisor
 #--
 #--  SALIDA:
 #--   -a0 (a): Resultado
 #--   -a1 (b): Resto
 #----------------------------------------------------
   .global _div

   # -- Guardar en la pila todos los registros estaticos usados
   STACK32
   STACK32_PUSH4(s0, s1, s2, s3)

   #-- 1. Inicialización: R1=0, R0=Dividendo, i=n
   #    s0 = R0, s1 = R1, s2 = divisor, s3=i
   li s1, 0   #-- R1=0
   mv s0, a0  #-- R0= dividendo
   mv s2, a1  #-- Divisor
   li s3, 32  #-- s3: Contador i=32

   #-- Bucle principal
 _div_loop:

   #-- 2. Desplazar a la izquierda: R1🡐R0🡐0
   mv a0, s0
   mv a1, s1
   li a2, 0
   jal shift_left1_64
   mv s0, a0
   mv s1, a1

   #-- 3. Si R1 < divisor, saltar al paso 6
   bltu s1, s2, _div_next

   #-- 4. R1 = R1 - divisor
   sub s1, s1, s2

   #-- 5. Poner bit de menor peso de R0 a 1
   ori s0, s0, 1
  
 _div_next:

   #-- 6. Decrementar i en 1
   addi s3, s3, -1
   
   #-- 7. Si i > 0 saltar al punto 2
   bgt s3, zero, _div_loop

   #-- 8. R0 contiene el resultado final (cociente)
   mv a0, s0

   #-- 9. R1 contiene el resto
   mv a1, s1

   #-- Recuperar registros estaticos de la pila
   STACK32_POP4(s0, s1, s2, s3)
   UNSTACK32

   ret
#------------------------------------

#----------- shift_left1_64(r0, r1, bit) ----------
shift_left1_64:
 #----------------------------------------------------
 #-- shift_left1_64(r0,r1, bit):
 #--
 #--    Desplazar un bit a la izquierda un registro de 64-bits
 #--
 #--      r1 <-- r0 <-- bit 
 #--
 #--  ENTRADA:
 #--   -a0 (r0): Registro 0 (menor peso)
 #--   -a1 (r1): Registro 1 (mayor peso)
 #--   -a2 (bit): Bit que se introduce por la derecha
 #--
 #--  SALIDA:
 #--   -a0: (r0) Parte baja desplazada
 #--   -a1: (r1) Parte alta desplazada
 #----------------------------------------------------
    .global shift_left1_64

    #-- t0: bit de mayor peso de r0
    slt t0, a0, zero

    #-- r1 << 1
    slli a1, a1, 1

    #-- Añadir el bit t0
    or a1, a1, t0

    #-- r0 << 1
    slli a0, a0, 1

    #-- Añadir el bit
    or a0, a0, a2
    ret
#--------------------------------------------------
