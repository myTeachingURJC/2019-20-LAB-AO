#------------------------------------------------------------
#-- MODULO BCD: Funciones para trabajar con números en BCD
#------------------------------------------------------------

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







#------------------------------------------------------
#-- Funciones anteriores, pendientes de clasificar 