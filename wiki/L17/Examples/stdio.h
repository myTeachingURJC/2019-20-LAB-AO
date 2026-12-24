#----------------------------------
#-- MACROS Y DEFINICIONES PARA 
#-- LA BIBLIOTECA STDIO
#----------------------------------

#------------------------ PUTS ---------------------------
#------------------------------------------------
#-- Imprimir cadena cuya direccion esta indicada
#-- en el registro proporcionado
#------------------------------------------------
.macro PUTSR(%reg)
  mv a0, %reg
  jal puts
.end_macro

#----------------------------------------
#-- Se pasa como parametro la etiqueta
#----------------------------------------
.macro PUTSL(%label)
  la a0, %label
  jal puts
.end_macro

#-----------------------------------------------
#-- Se pasa como parametro una cadena LITERAL  
#-----------------------------------------------
.macro PUTSI(%str)
	 .data
msg: .string %str

	.text
	la a0, msg
	jal puts
.end_macro


#---------------------- SPUTS_CHAR ----------------------
.macro SPUTS_CHARI(%buffer, %char)
  la a0, %buffer
  li a1, %char
  jal sputs_char
.end_macro

.macro SPUTS_CHARI(%char)
  li a1, %char
  jal sputs_char
.end_macro


#---------------------- SPUTS ----------------------
.macro SPUTSI(%buffer, %str)
  .data
 msg: .string %str
  .text
  la a0, %buffer
  la a1, msg
  jal sputs
.end_macro

.macro SPUTSI(%str)
  .data
 msg: .string %str
  .text
  la a1, msg
  jal sputs
.end_macro

#---------------------- SPUTS_U32 ------------------
.macro SPUTS_U32I(%buffer, %num)
  la a0, %buffer
  li a1, %num
  jal sputs_u32
.end_macro

.macro SPUTS_U32I(%num)
  li a1, %num
  jal sputs_u32
.end_macro

#---------------------- SPUTS_HEX32 -----------------
.macro SPUTS_HEX32I(%buffer, %num)
  la a0, %buffer
  li a1, %num
  jal sputs_hex32
.end_macro

.macro SPUTS_U32I(%num)
  li a1, %num
  jal sputs_hex32
.end_macro

#---------------------- SPUTS_HEX16 -----------------
.macro SPUTS_HEX16I(%buffer, %num)
  la a0, %buffer
  li a1, %num
  jal sputs_hex16
.end_macro

.macro SPUTS_HEX16I(%num)
  li a1, %num
  jal sputs_hex16
.end_macro


#---------------------- SPUTS_HEX8 -----------------
.macro SPUTS_HEX8I(%buffer, %num)
  la a0, %buffer
  li a1, %num
  jal sputs_hex8
.end_macro

.macro SPUTS_HEX8I(%num)
  li a1, %num
  jal sputs_hex8
.end_macro

#---------------------- SPUTS_HEX4 -----------------
.macro SPUTS_HEX4I(%buffer, %num)
  la a0, %buffer
  li a1, %num
  jal sputs_hex4
.end_macro

.macro SPUTS_HEX4I(%num)
  li a1, %num
  jal sputs_hex4
.end_macro


#---------------------- SPUTS_BIN32 -----------------
.macro SPUTS_BIN32I(%buffer, %num)
  la a0, %buffer
  li a1, %num
  jal sputs_bin32
.end_macro

.macro SPUTS_BIN32I(%num)
  li a1, %num
  jal sputs_bin32
.end_macro

#---------------------- SPUTS_BIN16 -----------------
.macro SPUTS_BIN16I(%buffer, %num)
  la a0, %buffer
  li a1, %num
  jal sputs_bin16
.end_macro

.macro SPUTS_BIN16I(%num)
  li a1, %num
  jal sputs_bin16
.end_macro

#---------------------- SPUTS_BIN8 -----------------
.macro SPUTS_BIN8I(%buffer, %num)
  la a0, %buffer
  li a1, %num
  jal sputs_bin8
.end_macro

.macro SPUTS_BIN8I(%num)
  li a1, %num
  jal sputs_bin8
.end_macro

#---------------------- SPUTS_BIN4 -----------------
.macro SPUTS_BIN4I(%buffer, %num)
  la a0, %buffer
  li a1, %num
  jal sputs_bin4
.end_macro

.macro SPUTS_BIN4I(%num)
  li a1, %num
  jal sputs_bin4
.end_macro

#---------------------- SPUTS_BIN2 -----------------
.macro SPUTS_BIN2I(%buffer, %num)
  la a0, %buffer
  li a1, %num
  jal sputs_bin2
.end_macro

.macro SPUTS_BIN2I(%num)
  li a1, %num
  jal sputs_bin2
.end_macro

#---------------------- SPUTS_BIN1 -----------------
.macro SPUTS_BIN1I(%buffer, %num)
  la a0, %buffer
  li a1, %num
  jal sputs_bin1
.end_macro

.macro SPUTS_BIN1I(%num)
  li a1, %num
  jal sputs_bin1
.end_macro

#---------------------- SPUTS_OCT32 -----------------
.macro SPUTS_OCT32I(%buffer, %num)
  la a0, %buffer
  li a1, %num
  jal sputs_oct32
.end_macro

.macro SPUTS_OCT32I(%num)
  li a1, %num
  jal sputs_oct32
.end_macro


#---------------------- SPUTS_OCT16 -----------------
.macro SPUTS_OCT16I(%buffer, %num)
  la a0, %buffer
  li a1, %num
  jal sputs_oct16
.end_macro

.macro SPUTS_OCT16I(%num)
  li a1, %num
  jal sputs_oct16
.end_macro

#---------------------- SPUTS_OCT8 -----------------
.macro SPUTS_OCT8I(%buffer, %num)
  la a0, %buffer
  li a1, %num
  jal sputs_oct8
.end_macro

.macro SPUTS_OCT8I(%num)
  li a1, %num
  jal sputs_oct8
.end_macro

#---------------------- SPUTS_OCT4 -----------------
.macro SPUTS_OCT4I(%buffer, %num)
  la a0, %buffer
  li a1, %num
  jal sputs_oct4
.end_macro

.macro SPUTS_OCT4I(%num)
  li a1, %num
  jal sputs_oct4
.end_macro

#---------------------- SPUTS_NUM_BASE -----------------
.macro SPUTS_NUM_BASEI(%buffer, %num, %base)
  la a0, %buffer
  li a1, %num
  li a2, %base
  jal sputs_num_base
.end_macro

.macro SPUTS_NUM_BASEI(%num, %base)
  li a1, %num
  li a2, %base
  jal sputs_num_base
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

#------------ SPUTS_NUMBER_BASE(buffer, num, num_size, base) ------------
.macro SPUTS_NUMBER_BASE(%buffer, %num, %num_size, %base)
  la a0, %buffer
  li a1, %num
  li a2, %num_size
  li a3, %base
  jal sputs_number_base
.end_macro

#------------ BCD_SET_DIGIT(value, ndig, bcd) ---------
.macro BCD_SET_DIGIT(%value, %ndig, %bcd)
  li a0, %value
  li a1, %ndig
  li a2, %bcd
  jal BCD_set_digit
.end_macro
