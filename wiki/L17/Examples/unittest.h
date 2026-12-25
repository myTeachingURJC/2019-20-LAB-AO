# -- Valores conocidos para asignar a los registros
# -- Estaticos y comprobar si alguna funcion ha cambiado
# -- su valor
	.eqv T_s0, 0xCAFEBACA
	.eqv T_s1, 0x11111111
	.eqv T_s2, 0x22222222
	.eqv T_s3, 0x33333333
	.eqv T_s4, 0x44444444
	.eqv T_s5, 0x55555555
	.eqv T_s6, 0x66666666
	.eqv T_s7, 0x77777777
	.eqv T_s8, 0x88888888
	.eqv T_s9, 0x99999999
	.eqv T_s10, 0xAAAAAAAA
	.eqv T_s11, 0xBBBBBBBB




#---------------------------------------
#-- Imprimir el titulo de test
#---------------------------------------
.macro TEST_TITTLE(%test_tittle)
	.data
 tittle: .string %test_tittle

	.text
	la a0, tittle
	jal puts
.end_macro

#---------------------------------------
#-- Imprimir el titulo de test en grande
#---------------------------------------
.macro TEST_TITTLE_BIG(%test_tittle)
	.data
 tittle: 
   .ascii "===========================================\n"
   .ascii "    "
   .ascii %test_tittle
   .ascii "\n"
   .string "===========================================\n"

	.text
	la a0, tittle
	jal puts
.end_macro


#------------------------------------------------------
#-- Imprimir mensaje de tests finalizados con exito 
#------------------------------------------------------
.macro TEST_SUCCESS
	.data
msg_success:
	.ascii "----------------------------------------\n"
	.ascii "----   TESTS FINALIZADOS CON EXITO!\n"
	.string "----------------------------------------\n\n"

	.text
	la a0, msg_success
	jal puts
.end_macro


#----------------------------------------
#-- Imprimir el mensaje del test actual 
#-- "TEST %test_num...."
#----------------------------------------
.macro TEST_NAME(%test_num)
   .data
 test_name: .ascii "> TEST "
            .ascii %test_num
			.string "...."
   .text
       la a0, test_name
	   jal puts 
.end_macro

#--------------------------------------
#-- Imprimir un mensaje
#--------------------------------------
.macro MESSAGE(%msg)
	.data
message:  .string %msg
	.text
		la a0, message
		jal puts
.end_macro

#-----------------------------------------
#-- Comparar que dos cadenas son iguales
#-- La cadena izquierda es una etiqueta
#-- La cadena derecha es un literal
#-----------------------------------------
.macro ASSERT_STR_EQUAL(%buffer, %str)
	.data
 result: .string %str

	.text
	la a0, %buffer
	la a1, result
	jal assert_str_equal
.end_macro

#----------------------------------------------------
#-- Compara que dos valores sean iguales
#-- El valor izquierdo es el devuelto por la funcion
#--   ES UN REGISTRO
#-- El valor derecho es el valor esperado. Es una
#--   constante
#----------------------------------------------------
.macro ASSERT_EQUAL(%reg1, %val)
	mv a0, %reg1
	li a1, %val
	jal assert_equal
.end_macro

#---------------------------------------------------------
#-- Comparar dos registros. Asegurarse que son iguales
#---------------------------------------------------------
.macro ASSERT_EQUAL_REGS(%reg1, %reg2)
	mv a0, %reg1
	mv a1, %reg2
	jal assert_equal
.end_macro

#------------------------------------------------------------
#-- Almacenar el valor del puntero de pila, para comprobar
#-- despues si su valor ha cambiado o no 
#------------------------------------------------------------
.macro CHECK_SP_BEGIN(%off)
	#-- Guardar el puntero de pila
	sw sp, %off(sp)
.end_macro

#------------------------------------------------
#-- Comprobar que el valor del SP es el correcto
#------------------------------------------------
.macro CHECK_SP_END(%off)
	MESSAGE("\n---- Registro SP\n")
	TEST_NAME("sp")
	lw t0, %off(sp)
	ASSERT_EQUAL_REGS(t0, sp)
.end_macro

#---------------------------------------------------------
#-- Asignar valores conocidos a los registros estaticos
#---------------------------------------------------------
.macro CHECK_STATICS_REGS_BEGIN
	li s0, T_s0
	li s1, T_s1
	li s2, T_s2
	li s3, T_s3
	li s4, T_s4
	li s5, T_s5
	li s6, T_s6
	li s7, T_s7
	li s8, T_s8
	li s9, T_s9
	li s10, T_s10
	li s11, T_s11
.end_macro

#------------------------------------------------------------
#-- Comprobar que los registros estáticos no han cambiado
#------------------------------------------------------------
.macro CHECK_STATICS_REGS_END

	MESSAGE("\n---- Registros estaticos\n")

	TEST_NAME("s0")
	ASSERT_EQUAL(s0, T_s0)

	TEST_NAME("s1")
	ASSERT_EQUAL(s1, T_s1)

	TEST_NAME("s2")
	ASSERT_EQUAL(s2, T_s2)

	TEST_NAME("s3")
	ASSERT_EQUAL(s3, T_s3)


	TEST_NAME("s4")
	ASSERT_EQUAL(s4, T_s4)

	TEST_NAME("s5")
	ASSERT_EQUAL(s5, T_s5)

	TEST_NAME("s6")
	ASSERT_EQUAL(s6, T_s6)

	TEST_NAME("s7")
	ASSERT_EQUAL(s7, T_s7)


	TEST_NAME("s8")
	ASSERT_EQUAL(s8, T_s8)

	TEST_NAME("s9")
	ASSERT_EQUAL(s9, T_s9)

	TEST_NAME("s10")
	ASSERT_EQUAL(s10, T_s10)

	TEST_NAME("s11")
	ASSERT_EQUAL(s11, T_s11)
.end_macro



