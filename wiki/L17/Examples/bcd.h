#---------------------------------
#-- MACROS Y DEFINICIONES PARA
#-- LA BIBLIOTECA BCD
#---------------------------------

  # -- Byte de terminacion para los numeros BCD desempaquetados
  .eqv UNPACKED_BCD_END 0x10

  #-- Tamaño maximo del buffer BCD 
  .eqv MAX_BCD_BUFFER 33

  #-- Constantes relacionadas con la base
  .eqv BASE_BINARIA 2
  .eqv BASE_OCTAL   8
  .eqv BASE_DECIMAL 10
  .eqv BASE_HEXADECIMAL 16
  
  #-- Constantes relacionadas con el numero maximo de digitos
  #-------- Sistema decimal
  #-- Numero maximo de digitos decimales para representar
  #-- un numero de 32 bits
  .eqv U32_MAX_DIGITS  10

  #-- Numero maximo de digitos hexadecimales para representar
  #-- un numero de 32 bits
  .eqv HEX32_MAX_DIGITS 8

  ##-- Numero maximo de digitos hexadecimales para representar
  #-- un numero de 16 bits
  .eqv HEX16_MAX_DIGITS 4
  .eqv HEX8_MAX_DIGITS  2
  .eqv HEX4_MAX_DIGITS  1

  .eqv OCT32_MAX_DIGITS 11
  .eqv OCT16_MAX_DIGITS 6
  .eqv OCT8_MAX_DIGITS  3
  .eqv OCT4_MAX_DIGITS  1

  .eqv BIN32_MAX_DIGITS 32
  .eqv BIN16_MAX_DIGITS 16
  .eqv BIN8_MAX_DIGITS 8
  .eqv BIN4_MAX_DIGITS 4
  .eqv BIN2_MAX_DIGITS 2
  .eqv BIN1_MAX_DIGITS 1

##-- Constantes para especificar la BASE
  .eqv BASE_2 2
  .eqv BASE_3 3
  .eqv BASE_4 4
  .eqv BASE_5 5
  .eqv BASE_6 6
  .eqv BASE_7 7
  .eqv BASE_8 8
  .eqv BASE_9 9
  .eqv BASE_10 10
  .eqv BASE_11 11
  .eqv BASE_12 12
  .eqv BASE_13 13
  .eqv BASE_14 14
  .eqv BASE_15 15
  .eqv BASE_16 16

#------------------------ BCD_to_ASCII(dig) ------------
.macro BCD_TO_ASCII(%dig)
  li a0, %dig
  jal BCD_to_ascii
.end_macro

#------------------------ UNPACKEDBCD_TO_STRING() -------
.macro UNPACKEDBCD_TO_STRING(%buffer_str, %buffer_bcd)
  la a0, %buffer_str
	la a1, %buffer_bcd
	jal unpackedBCD_to_string
.end_macro

.macro UNPACKEDBCD_TO_STRING(%buffer_str)
  la a0, %buffer_str
	jal unpackedBCD_to_string
.end_macro

#------------------------ UNPACKEDBCD_SKIP_LEADING_0S() -----
.macro UNPACKEDBCD_SKIP_LEADING_0S(%buffer_bcd)
  la a0, %buffer_bcd
  jal unpackedBCD_skip_leading_0s
.end_macro

#----------- U32_TO_UNPACKEDBCD(buffer_bcd, size, num, base) ---
.macro U32_TO_UNPACKEDBCD(%buffer_bcd, %size, %num, %base)
  la a0, %buffer_bcd
  li a1, %size
  li a2, %num
  li a3, %base
  jal u32_to_unpackedBCD
.end_macro

#------------------------ BCD_GET_DIGIT_SIZE ------------
.macro BCD_GET_DIGIT_SIZE(%base)
  li a0, %base
	jal BCD_get_digit_size
.end_macro

#------------------------ BCD_GET_MAX_DIGITS ------------
.macro BCD_GET_MAX_DIGITS(%base)
  li a0, %base
	jal BCD_get_max_digits
.end_macro








#------------------------ BCD_GET_NUMBER_OF_DIGITIS ------------
.macro BCD_GET_NUMBER_OF_DIGITS(%num_size, %dig_size) 
  li a0, %num_size
  li a1, %dig_size
  jal BCD_get_number_of_digits
.end_macro  


#------------ BCD_GET_DIGIT_POS(ndig, size) -------------------
.macro BCD_GET_DIGIT_POS(%ndig, %size)
  li a0, %ndig
  li a1, %size
  jal BCD_get_digit_pos
.end_macro

#------------ BCD_GET_DIGIT(value, ndig, dig_size) ------------
.macro BCD_GET_DIGIT(%value, %ndig, %dig_size)
  li a0, %value
  li a1, %ndig
  li a2, %dig_size
  jal BCD_get_digit
.end_macro

#------------ BCD_SET_DIGIT(value, ndig, bcd) ---------
.macro BCD_SET_DIGIT(%value, %ndig, %bcd)
  li a0, %value
  li a1, %ndig
  li a2, %bcd
  jal BCD_set_digit
.end_macro
