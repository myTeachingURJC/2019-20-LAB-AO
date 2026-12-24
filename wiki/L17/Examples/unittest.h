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
.macro ASSERT_EQUAL(%val1, %val2)
	mv a0, %val1
	li a1, %val2
	jal assert_equal
.end_macro
