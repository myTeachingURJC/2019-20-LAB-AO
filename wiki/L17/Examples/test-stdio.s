#----------------------------------------------
#-- Pruebas unitarias de la biblioteca STDIO 
#----------------------------------------------
	.include "so.h"
	.include "stdio.h"
	.include "bcd.h"
	.include "unittest.h"
	.include "stack.h"

	#-- Longitud maxima del buffer de pruebas
	.eqv MAX_BUFFER_STR 256

	.data
	#-- Buffer de prueba para imprimir
buffer: .space MAX_BUFFER_STR

	.text
	
	#-----------------------------
	#-- TESTS UNITARIOS
	#-----------------------------

	#jal unittest_sputs_char
	#jal unittest_sputs
	#jal unittest_sputs_u32
	#jal unittest_sputs_hex32
	#jal unittest_sputs_hex16
	#jal unittest_sputs_hex8
	#jal unittest_sputs_hex4
	#jal unittest_sputs_bin32
	#jal unittest_sputs_bin16
	#jal unittest_sputs_bin8
	#jal unittest_sputs_bin4
	#jal unittest_sputs_bin2
	#jal unittest_sputs_bin1
	#jal unittest_sputs_oct32
	#jal unittest_sputs_oct16
	#jal unittest_sputs_oct8
	#jal unittest_sputs_oct4
	jal unittest_sputs_num_base



	#jal unittest_BCD_get_mask
	#jal unittest_BCD_get_digit_size
	#jal unittest_BCD_get_number_of_digits
	#jal unittest_BCD_get_digit_pos
	#jal unittest_BCD_get_digit
	#jal unittest_BCD_to_ascii
	#jal unittest_sputs_number_base_bin
	#jal unittest_sputs_number_base_cuat
	#jal unittest_sputs_number_base_oct
	#jal unittest_sputs_number_base_hex
	#jal unittest_BCD_set_digit
	#jal unittest_sputs_uint

	#-- Terminar
	EXIT


#----------------------
unittest_sputs_char:
  #-------------------------------------------
  #-- Pruebas unitarias de sputs_char()
  #-------------------------------------------

	STACK64
    STACK64_PUSH_ALL_STATICS
	
	#-- Comprobar los registros estaticos: Comienzo
	CHECK_STATICS_REGS_BEGIN
	

	TEST_TITTLE("----- sputs_char()--------\n")

	#------- Impresion de un caracter
	TEST_NAME("1")
	SPUTS_CHARI(buffer, 'A')
	ASSERT_STR_EQUAL(buffer, "A")

	#--------- Impresion de dos caracteres
	TEST_NAME("2")
	SPUTS_CHARI(buffer, 'X')
	SPUTS_CHARI('Y')
	ASSERT_STR_EQUAL(buffer, "XY")

	#---- Impresion de tres caracteres
	TEST_NAME("3")
	SPUTS_CHARI(buffer, '1')
	SPUTS_CHARI('2')
	SPUTS_CHARI('3')
	ASSERT_STR_EQUAL(buffer, "123")

	#-- Comprobacion de los registros estaticos
	CHECK_STATICS_REGS_END

	STACK64_POP_ALL_STATICS
	UNSTACK64
	ret
#----------------------

#----------------------
unittest_sputs:
	#-------------------------------------------
	#-- Pruebas unitarias de sputs()
	#-------------------------------------------
	STACK64
	STACK64_PUSH_ALL_STATICS
	CHECK_STATICS_REGS_BEGIN

	TEST_TITTLE("----- sputs()--------\n")

	#-- Imprimir una cadena vacia
	TEST_NAME("1")
	SPUTSI(buffer, "")
	ASSERT_STR_EQUAL(buffer, "")

	#-- Imprimir una cadena de un caracter
	TEST_NAME("2")
	SPUTSI(buffer, "A")
	ASSERT_STR_EQUAL(buffer, "A")

	#-- Imprimir una cadena de varios caracteres
	TEST_NAME("3")
	SPUTSI(buffer, "Hola Mundo!")
	ASSERT_STR_EQUAL(buffer, "Hola Mundo!")

	#-- Concatenar dos cadenas
	TEST_NAME("4")
	SPUTSI(buffer, "A")
	SPUTSI("B")
	ASSERT_STR_EQUAL(buffer, "AB")
	
	#-- Concatenar dos cadenas
	TEST_NAME("5")
	SPUTSI(buffer, "Test1-")
	SPUTSI("Test2")
	ASSERT_STR_EQUAL(buffer, "Test1-Test2")

	#-- Concatenar caracter + cadena
	TEST_NAME("6")
	SPUTS_CHARI(buffer, '*')
	SPUTSI("HOLA")
	ASSERT_STR_EQUAL(buffer, "*HOLA")

	#-- Concatenar cadena + caracter
	TEST_NAME("7")
	SPUTSI(buffer, "HOLA")
	SPUTS_CHARI('*')
	ASSERT_STR_EQUAL(buffer, "HOLA*")

	CHECK_STATICS_REGS_END
	STACK64_POP_ALL_STATICS
	UNSTACK64
	ret
#----------------------

#----------------------
unittest_sputs_u32:
	#-------------------------------------------
	#-- Pruebas unitarias de sputs_u32()
	#-------------------------------------------
	STACK64
	STACK64_PUSH_ALL_STATICS
	CHECK_STATICS_REGS_BEGIN

	TEST_TITTLE("----- sputs_u32()--------\n")

	#----------  TEST sputs_u32(0) = "0"
	TEST_NAME("1")
	SPUTS_U32I(buffer, 0)
	ASSERT_STR_EQUAL(buffer, "0")

	#----------  TEST sputs_u32(1) = "1"
	TEST_NAME("2")
	SPUTS_U32I(buffer, 1)
	ASSERT_STR_EQUAL(buffer, "1")

	#----------  TEST sputs_u32(56) = "56"
	TEST_NAME("3")
	SPUTS_U32I(buffer, 56)
	ASSERT_STR_EQUAL(buffer, "56")

	#----------  TEST sputs_u32(123) = "123"
	TEST_NAME("4")
	SPUTS_U32I(buffer, 123)
	ASSERT_STR_EQUAL(buffer, "123")

	#----------  TEST sputs_u32(2026) = "2026"
	TEST_NAME("5")
	SPUTS_U32I(buffer, 2026)
	ASSERT_STR_EQUAL(buffer, "2026")

	#----------  TEST sputs_u32(0xFFFFFFFF) = "4294967295"
	TEST_NAME("6")
	SPUTS_U32I(buffer, 0xFFFFFFFF)
	ASSERT_STR_EQUAL(buffer, "4294967295")

	#----------  TEST sputs_u32(1234567890) = "1234567890"
	TEST_NAME("7")
	SPUTS_U32I(buffer, 1234567890)
	ASSERT_STR_EQUAL(buffer, "1234567890")

	CHECK_STATICS_REGS_END
	STACK64_POP_ALL_STATICS
	UNSTACK64
	ret
#-----------------------

#----------------------
unittest_sputs_hex32:
	#-------------------------------------------
	#-- Pruebas unitarias de sputs_hex32()
	#-------------------------------------------
	STACK64
	STACK64_PUSH_ALL_STATICS
	CHECK_STATICS_REGS_BEGIN

	TEST_TITTLE("----- sputs_hex32()--------\n")

	#----------  TEST sputs_hex32(0) = "00000000"
	TEST_NAME("1")
	SPUTS_HEX32I(buffer, 0)
	ASSERT_STR_EQUAL(buffer, "00000000")

	#----------  TEST sputs_hex32(1) = "00000001"
	TEST_NAME("2")
	SPUTS_HEX32I(buffer, 1)
	ASSERT_STR_EQUAL(buffer, "00000001")

	#----------  TEST sputs_hex32(0xDA) = "000000DA"
	TEST_NAME("3")
	SPUTS_HEX32I(buffer, 0xDA)
	ASSERT_STR_EQUAL(buffer, "000000DA")

	#----------  TEST sputs_hex32(0xCAFE) = "0000CAFE"
	TEST_NAME("4")
	SPUTS_HEX32I(buffer, 0xCAFE)
	ASSERT_STR_EQUAL(buffer, "0000CAFE")

	#----------  TEST sputs_hex32(0xBEBECAFE) = "BEBECAFE"
	TEST_NAME("5")
	SPUTS_HEX32I(buffer, 0xBEBECAFE)
	ASSERT_STR_EQUAL(buffer, "BEBECAFE")

	CHECK_STATICS_REGS_END
	STACK64_POP_ALL_STATICS
	UNSTACK64
	ret
#-----------------------

#----------------------
unittest_sputs_hex16:
	#-------------------------------------------
	#-- Pruebas unitarias de sputs_hex16()
	#-------------------------------------------
	STACK64
	STACK64_PUSH_ALL_STATICS
	CHECK_STATICS_REGS_BEGIN

	TEST_TITTLE("----- sputs_hex16()--------\n")

	#----------  TEST sputs_hex16(0) = "0000"
	TEST_NAME("1")
	SPUTS_HEX16I(buffer, 0)
	ASSERT_STR_EQUAL(buffer, "0000")

	#----------  TEST sputs_hex16(1) = "0001"
	TEST_NAME("2")
	SPUTS_HEX16I(buffer, 1)
	ASSERT_STR_EQUAL(buffer, "0001")

	#----------  TEST sputs_hex16(0xDA) = "00DA"
	TEST_NAME("3")
	SPUTS_HEX16I(buffer, 0xDA)
	ASSERT_STR_EQUAL(buffer, "00DA")

	#----------  TEST sputs_hex16(0xCAFE) = "CAFE"
	TEST_NAME("4")
	SPUTS_HEX16I(buffer, 0xCAFE)
	ASSERT_STR_EQUAL(buffer, "CAFE")

	#----------  TEST sputs_hex16(0xBEBECAFE) = "CAFE"
	TEST_NAME("5")
	SPUTS_HEX16I(buffer, 0xCAFE)
	ASSERT_STR_EQUAL(buffer, "CAFE")

	CHECK_STATICS_REGS_END
	STACK64_POP_ALL_STATICS
	UNSTACK64
	ret
#-----------------------

#----------------------
unittest_sputs_hex8:
	#-------------------------------------------
	#-- Pruebas unitarias de sputs_hex8()
	#-------------------------------------------
	STACK64
	STACK64_PUSH_ALL_STATICS
	CHECK_STATICS_REGS_BEGIN

	TEST_TITTLE("----- sputs_hex8()--------\n")

	#----------  TEST sputs_hex8(0) = "00"
	TEST_NAME("1")
	SPUTS_HEX8I(buffer, 0)
	ASSERT_STR_EQUAL(buffer, "00")

	#----------  TEST sputs_hex8(1) = "01"
	TEST_NAME("2")
	SPUTS_HEX8I(buffer, 1)
	ASSERT_STR_EQUAL(buffer, "01")

	#----------  TEST sputs_hex8(0xDA) = "DA"
	TEST_NAME("3")
	SPUTS_HEX8I(buffer, 0xDA)
	ASSERT_STR_EQUAL(buffer, "DA")

	#----------  TEST sputs_hex8(0xCAFE) = "FE"
	TEST_NAME("4")
	SPUTS_HEX8I(buffer, 0xFE)
	ASSERT_STR_EQUAL(buffer, "FE")

	#----------  TEST sputs_hex8(0xDABA) = "BA"
	TEST_NAME("5")
	SPUTS_HEX8I(buffer, 0xDABA)
	ASSERT_STR_EQUAL(buffer, "BA")

	CHECK_STATICS_REGS_END
	STACK64_POP_ALL_STATICS
	UNSTACK64
	ret
#-----------------------

#----------------------
unittest_sputs_hex4:
	#-------------------------------------------
	#-- Pruebas unitarias de sputs_hex4()
	#-------------------------------------------
	STACK64
	STACK64_PUSH_ALL_STATICS
	CHECK_STATICS_REGS_BEGIN

	TEST_TITTLE("----- sputs_hex4()--------\n")

	#----------  TEST sputs_hex4(0) = "0"
	TEST_NAME("1")
	SPUTS_HEX4I(buffer, 0)
	ASSERT_STR_EQUAL(buffer, "0")

	#----------  TEST sputs_hex4(1) = "1"
	TEST_NAME("2")
	SPUTS_HEX4I(buffer, 1)
	ASSERT_STR_EQUAL(buffer, "1")

	#----------  TEST sputs_hex4(0xDA) = "FA"
	TEST_NAME("3")
	SPUTS_HEX4I(buffer, 0xFA)
	ASSERT_STR_EQUAL(buffer, "A")

	#----------  TEST sputs_hex4(0xCAFE) = "E"
	TEST_NAME("4")
	SPUTS_HEX4I(buffer, 0xCAFE)
	ASSERT_STR_EQUAL(buffer, "E")

	CHECK_STATICS_REGS_END
	STACK64_POP_ALL_STATICS
	UNSTACK64
	ret
#-----------------------

#----------------------
unittest_sputs_bin32:
	#-------------------------------------------
	#-- Pruebas unitarias de sputs_bin32()
	#-------------------------------------------
	STACK64
	STACK64_PUSH_ALL_STATICS
	CHECK_STATICS_REGS_BEGIN

	TEST_TITTLE("----- sputs_bin32()--------\n")

	#----------  TEST sputs_bin32(0) = "00000000000000000000000000000000"
	TEST_NAME("1")
	SPUTS_BIN32I(buffer, 0)
	ASSERT_STR_EQUAL(buffer, "00000000000000000000000000000000")

	#----------  TEST sputs_bin32(1) = "00000000000000000000000000000001"
	TEST_NAME("2")
	SPUTS_BIN32I(buffer, 1)
	ASSERT_STR_EQUAL(buffer, "00000000000000000000000000000001")

	#----------  TEST sputs_bin32(0xAA) = "00000000000000000000000010101010"
	TEST_NAME("3")
	SPUTS_BIN32I(buffer, 0xAA)
	ASSERT_STR_EQUAL(buffer, "00000000000000000000000010101010")

	#----------  TEST sputs_bin32(0xF0F0) = "00000000000000001111000011110000"
	TEST_NAME("4")
	SPUTS_BIN32I(buffer, 0xF0F0)
	ASSERT_STR_EQUAL(buffer, "00000000000000001111000011110000")

	#----------  TEST sputs_bin32(0xAAFF0F0F) = "10101010111111110000111100001111"
	TEST_NAME("5")
	SPUTS_BIN32I(buffer, 0xAAFF0F0F)
	ASSERT_STR_EQUAL(buffer, "10101010111111110000111100001111")

	#----------  TEST sputs_bin32(0xFFFFFFFF) = "11111111111111111111111111111111"
	TEST_NAME("6")
	SPUTS_BIN32I(buffer, 0xFFFFFFFF)
	ASSERT_STR_EQUAL(buffer, "11111111111111111111111111111111")

	CHECK_STATICS_REGS_END
	STACK64_POP_ALL_STATICS
	UNSTACK64
	ret
#-----------------------

#----------------------
unittest_sputs_bin16:
	#-------------------------------------------
	#-- Pruebas unitarias de sputs_bin16()
	#-------------------------------------------
	STACK64
	STACK64_PUSH_ALL_STATICS
	CHECK_STATICS_REGS_BEGIN

	TEST_TITTLE("----- sputs_bin16()--------\n")

	#----------  TEST sputs_bin16(0) = "0000000000000000"
	TEST_NAME("1")
	SPUTS_BIN16I(buffer, 0)
	ASSERT_STR_EQUAL(buffer, "0000000000000000")

	#----------  TEST sputs_bin16(1) = "0000000000000001"
	TEST_NAME("2")
	SPUTS_BIN16I(buffer, 1)
	ASSERT_STR_EQUAL(buffer, "0000000000000001")

	#----------  TEST sputs_bin16(0xAA) = "0000000010101010"
	TEST_NAME("3")
	SPUTS_BIN16I(buffer, 0xAA)
	ASSERT_STR_EQUAL(buffer, "0000000010101010")

	#----------  TEST sputs_bin16(0xF0F0) = "1111000011110000"
	TEST_NAME("4")
	SPUTS_BIN16I(buffer, 0xF0F0)
	ASSERT_STR_EQUAL(buffer, "1111000011110000")

	#----------  TEST sputs_bin16(0xAAFF0F0F) = "0000111100001111"
	TEST_NAME("5")
	SPUTS_BIN16I(buffer, 0xAAFF0F0F)
	ASSERT_STR_EQUAL(buffer, "0000111100001111")

	#----------  TEST sputs_bin16(0xFFFFFFFF) = "1111111111111111"
	TEST_NAME("6")
	SPUTS_BIN16I(buffer, 0xFFFFFFFF)
	ASSERT_STR_EQUAL(buffer, "1111111111111111")

	CHECK_STATICS_REGS_END
	STACK64_POP_ALL_STATICS
	UNSTACK64
	ret
#-----------------------

#----------------------
unittest_sputs_bin8:
	#-------------------------------------------
	#-- Pruebas unitarias de sputs_bin8()
	#-------------------------------------------
	STACK64
	STACK64_PUSH_ALL_STATICS
	CHECK_STATICS_REGS_BEGIN

	TEST_TITTLE("----- sputs_bin8()--------\n")

	#----------  TEST sputs_bin8(0) = "00000000"
	TEST_NAME("1")
	SPUTS_BIN8I(buffer, 0)
	ASSERT_STR_EQUAL(buffer, "00000000")

	#----------  TEST sputs_bin8(1) = "00000001"
	TEST_NAME("2")
	SPUTS_BIN8I(buffer, 1)
	ASSERT_STR_EQUAL(buffer, "00000001")

	#----------  TEST sputs_bin8(0xAA) = "10101010"
	TEST_NAME("3")
	SPUTS_BIN8I(buffer, 0xAA)
	ASSERT_STR_EQUAL(buffer, "10101010")

	#----------  TEST sputs_bin8(0xF0F0) = "11110000"
	TEST_NAME("4")
	SPUTS_BIN8I(buffer, 0xF0F0)
	ASSERT_STR_EQUAL(buffer, "11110000")

	#----------  TEST sputs_bin8(0xFFFFFFFF) = "11111111"
	TEST_NAME("5")
	SPUTS_BIN8I(buffer, 0xFFFFFFFF)
	ASSERT_STR_EQUAL(buffer, "11111111")

	CHECK_STATICS_REGS_END
	STACK64_POP_ALL_STATICS
	UNSTACK64
	ret
#-----------------------

#----------------------
unittest_sputs_bin4:
	#-------------------------------------------
	#-- Pruebas unitarias de sputs_bin4()
	#-------------------------------------------
	STACK64
	STACK64_PUSH_ALL_STATICS
	CHECK_STATICS_REGS_BEGIN

	TEST_TITTLE("----- sputs_bin4()--------\n")

	#----------  TEST sputs_bin4(0) = "0000"
	TEST_NAME("1")
	SPUTS_BIN4I(buffer, 0)
	ASSERT_STR_EQUAL(buffer, "0000")

	#----------  TEST sputs_bin4(1) = "0001"
	TEST_NAME("2")
	SPUTS_BIN4I(buffer, 1)
	ASSERT_STR_EQUAL(buffer, "0001")

	#----------  TEST sputs_bin4(0xA) = "1010"
	TEST_NAME("3")
	SPUTS_BIN4I(buffer, 0xA)
	ASSERT_STR_EQUAL(buffer, "1010")

	#----------  TEST sputs_bin4(0xFA) = "1010"
	TEST_NAME("4")
	SPUTS_BIN4I(buffer, 0xFA)
	ASSERT_STR_EQUAL(buffer, "1010")

	#----------  TEST sputs_bin4(0xFFFFFFFF) = "1111"
	TEST_NAME("5")
	SPUTS_BIN4I(buffer, 0xFFFFFFFF)
	ASSERT_STR_EQUAL(buffer, "1111")

	CHECK_STATICS_REGS_END
	STACK64_POP_ALL_STATICS
	UNSTACK64
	ret
#-----------------------

#----------------------
unittest_sputs_bin2:
	#-------------------------------------------
	#-- Pruebas unitarias de sputs_bin2()
	#-------------------------------------------
	STACK64
	STACK64_PUSH_ALL_STATICS
	CHECK_STATICS_REGS_BEGIN

	TEST_TITTLE("----- sputs_bin2()--------\n")

	#----------  TEST sputs_bin2(0) = "00"
	TEST_NAME("1")
	SPUTS_BIN2I(buffer, 0)
	ASSERT_STR_EQUAL(buffer, "00")

	#----------  TEST sputs_bin2(1) = "01"
	TEST_NAME("2")
	SPUTS_BIN2I(buffer, 1)
	ASSERT_STR_EQUAL(buffer, "01")

	#----------  TEST sputs_bin2(0x2) = "10"
	TEST_NAME("3")
	SPUTS_BIN2I(buffer, 0x2)
	ASSERT_STR_EQUAL(buffer, "10")

	#----------  TEST sputs_bin2(0xF) = "11"
	TEST_NAME("4")
	SPUTS_BIN2I(buffer, 0xF)
	ASSERT_STR_EQUAL(buffer, "11")

	#----------  TEST sputs_bin2(0xFFFFFFFF) = "1111"
	TEST_NAME("5")
	SPUTS_BIN2I(buffer, 0xFFFFFFFF)
	ASSERT_STR_EQUAL(buffer, "11")

	CHECK_STATICS_REGS_END
	STACK64_POP_ALL_STATICS
	UNSTACK64
	ret
#-----------------------

#----------------------
unittest_sputs_bin1:
	#-------------------------------------------
	#-- Pruebas unitarias de sputs_bin1()
	#-------------------------------------------
	STACK64
	STACK64_PUSH_ALL_STATICS
	CHECK_STATICS_REGS_BEGIN

	TEST_TITTLE("----- sputs_bin1()--------\n")

	#----------  TEST sputs_bin1(0) = "0"
	TEST_NAME("1")
	SPUTS_BIN1I(buffer, 0)
	ASSERT_STR_EQUAL(buffer, "0")

	#----------  TEST sputs_bin1(1) = "1"
	TEST_NAME("2")
	SPUTS_BIN1I(buffer, 1)
	ASSERT_STR_EQUAL(buffer, "1")

	#----------  TEST sputs_bin1(0x2) = "1"
	TEST_NAME("3")
	SPUTS_BIN1I(buffer, 0xF)
	ASSERT_STR_EQUAL(buffer, "1")

	CHECK_STATICS_REGS_END
	STACK64_POP_ALL_STATICS
	UNSTACK64
	ret
#-----------------------

#----------------------
unittest_sputs_oct32:
	#-------------------------------------------
	#-- Pruebas unitarias de sputs_oct32()
	#-------------------------------------------
	STACK64
	STACK64_PUSH_ALL_STATICS
	CHECK_STATICS_REGS_BEGIN

	TEST_TITTLE("----- sputs_oct32()--------\n")

	#----------  TEST sputs_oct32(0) = "00000000000"
	TEST_NAME("1")
	SPUTS_OCT32I(buffer, 0)
	ASSERT_STR_EQUAL(buffer, "00000000000")

	#----------  TEST sputs_oct32(1) = "00000000001"
	TEST_NAME("2")
	SPUTS_OCT32I(buffer, 1)
	ASSERT_STR_EQUAL(buffer, "00000000001")

	#----------  TEST sputs_oct32(0o10) = "00000000010"
	TEST_NAME("3")
	SPUTS_OCT32I(buffer, 0x8)
	ASSERT_STR_EQUAL(buffer, "00000000010")

	#----------  TEST sputs_oct32(0o77) = "00000000077"
	TEST_NAME("4")
	SPUTS_OCT32I(buffer, 0x3F)
	ASSERT_STR_EQUAL(buffer, "00000000077")

	#----------  TEST sputs_oct32(0o1234) = "00000001234"
	TEST_NAME("5")
	SPUTS_OCT32I(buffer, 0x29C)
	ASSERT_STR_EQUAL(buffer, "00000001234")

	#----------  TEST sputs_oct32(0o7777) = "00000007777"
	TEST_NAME("6")
	SPUTS_OCT32I(buffer, 0xFFF)
	ASSERT_STR_EQUAL(buffer, "00000007777")

	#----------  TEST sputs_oct32(0o12345670) = "00012345670"
	TEST_NAME("7")
	SPUTS_OCT32I(buffer, 0x29cbb8)
	ASSERT_STR_EQUAL(buffer, "00012345670")

	#----------  TEST sputs_oct32(0o77777777) = "00077777777"
	TEST_NAME("8")
	SPUTS_OCT32I(buffer, 0xFFFFFF)
	ASSERT_STR_EQUAL(buffer, "00077777777")

	#----------  TEST sputs_oct32(0o12345670123) = "12345670123"
	TEST_NAME("9")
	SPUTS_OCT32I(buffer, 0x53977053)
	ASSERT_STR_EQUAL(buffer, "12345670123")

	#----------  TEST sputs_oct32(0xFFFFFFFF) = "37777777777"
	TEST_NAME("10")
	SPUTS_OCT32I(buffer, 0xFFFFFFFF)
	ASSERT_STR_EQUAL(buffer, "37777777777")

	CHECK_STATICS_REGS_END
	STACK64_POP_ALL_STATICS
	UNSTACK64
	ret
#-----------------------

#----------------------
unittest_sputs_oct16:
	#-------------------------------------------
	#-- Pruebas unitarias de sputs_oct16()
	#-------------------------------------------
	STACK64
	STACK64_PUSH_ALL_STATICS
	CHECK_STATICS_REGS_BEGIN

	TEST_TITTLE("----- sputs_oct16()--------\n")

	#----------  TEST sputs_oct16(0) = "000000"
	TEST_NAME("1")
	SPUTS_OCT16I(buffer, 0)
	ASSERT_STR_EQUAL(buffer, "000000")

	#----------  TEST sputs_oct16(1) = "000001"
	TEST_NAME("2")
	SPUTS_OCT16I(buffer, 1)
	ASSERT_STR_EQUAL(buffer, "000001")

	#----------  TEST sputs_oct16(0o10) = "000010"
	TEST_NAME("3")
	SPUTS_OCT16I(buffer, 0x8)
	ASSERT_STR_EQUAL(buffer, "000010")

	#----------  TEST sputs_oct16(0o77) = "000077"
	TEST_NAME("4")
	SPUTS_OCT16I(buffer, 0x3F)
	ASSERT_STR_EQUAL(buffer, "000077")

	#----------  TEST sputs_oct16(0o1234) = "001234"
	TEST_NAME("5")
	SPUTS_OCT16I(buffer, 0x29C)
	ASSERT_STR_EQUAL(buffer, "001234")

	#----------  TEST sputs_oct16(0o7777) = "007777"
	TEST_NAME("6")
	SPUTS_OCT16I(buffer, 0xFFF)
	ASSERT_STR_EQUAL(buffer, "007777")

	#----------  TEST sputs_oct16(0o12345670) = "345670"
	TEST_NAME("7")
	SPUTS_OCT16I(buffer, 0x29cbb8)
	ASSERT_STR_EQUAL(buffer, "345670")

	#----------  TEST sputs_oct16(0o77777777) = "777777"
	TEST_NAME("8")
	SPUTS_OCT16I(buffer, 0xFFFFFFFF)
	ASSERT_STR_EQUAL(buffer, "777777")


	CHECK_STATICS_REGS_END
	STACK64_POP_ALL_STATICS
	UNSTACK64
	ret
#-----------------------

#----------------------
unittest_sputs_oct8:
	#-------------------------------------------
	#-- Pruebas unitarias de sputs_oct8()
	#-------------------------------------------
	STACK64
	STACK64_PUSH_ALL_STATICS
	CHECK_STATICS_REGS_BEGIN

	TEST_TITTLE("----- sputs_oct8()--------\n")

	#----------  TEST sputs_oct8(0) = "000"
	TEST_NAME("1")
	SPUTS_OCT8I(buffer, 0)
	ASSERT_STR_EQUAL(buffer, "000")

	#----------  TEST sputs_oct8(1) = "001"
	TEST_NAME("2")
	SPUTS_OCT8I(buffer, 1)
	ASSERT_STR_EQUAL(buffer, "001")

	#----------  TEST sputs_oct8(0o10) = "010"
	TEST_NAME("3")
	SPUTS_OCT8I(buffer, 0x8)
	ASSERT_STR_EQUAL(buffer, "010")

	#----------  TEST sputs_oct8(0o77) = "077"
	TEST_NAME("4")
	SPUTS_OCT8I(buffer, 0x3F)
	ASSERT_STR_EQUAL(buffer, "077")

	#----------  TEST sputs_oct8(0o1234) = "234"
	TEST_NAME("5")
	SPUTS_OCT8I(buffer, 0x29C)
	ASSERT_STR_EQUAL(buffer, "234")

	#----------  TEST sputs_oct8(0o7777) = "777"
	TEST_NAME("6")
	SPUTS_OCT8I(buffer, 0xFFFFFFFF)
	ASSERT_STR_EQUAL(buffer, "777")


	CHECK_STATICS_REGS_END
	STACK64_POP_ALL_STATICS
	UNSTACK64
	ret
#-----------------------

#----------------------
unittest_sputs_oct4:
	#-------------------------------------------
	#-- Pruebas unitarias de sputs_oct4()
	#-------------------------------------------
	STACK64
	STACK64_PUSH_ALL_STATICS
	CHECK_STATICS_REGS_BEGIN

	TEST_TITTLE("----- sputs_oct4()--------\n")

	#----------  TEST sputs_oct4(0) = "0"
	TEST_NAME("1")
	SPUTS_OCT4I(buffer, 0)
	ASSERT_STR_EQUAL(buffer, "0")

	#----------  TEST sputs_oct4(1) = "1"
	TEST_NAME("2")
	SPUTS_OCT4I(buffer, 1)
	ASSERT_STR_EQUAL(buffer, "1")

	#----------  TEST sputs_oct4(0o10) = "0"
	TEST_NAME("3")
	SPUTS_OCT4I(buffer, 0x8)
	ASSERT_STR_EQUAL(buffer, "0")

	#----------  TEST sputs_oct4(0o77) = "7"
	TEST_NAME("4")
	SPUTS_OCT4I(buffer, 0xFFFFFFFF)
	ASSERT_STR_EQUAL(buffer, "7")


	CHECK_STATICS_REGS_END
	STACK64_POP_ALL_STATICS
	UNSTACK64
	ret
#-----------------------

#----------------------
unittest_sputs_num_base:
	#-------------------------------------------
	#-- Pruebas unitarias de sputs_num_base()
	#-------------------------------------------
	STACK64
	STACK64_PUSH_ALL_STATICS
	CHECK_STATICS_REGS_BEGIN

	TEST_TITTLE("----- sputs_num_base()--------\n")

    #------------- PRUEBAS EN BASE 2 (BINARIA)
	#----------  TEST sputs_num_base(0xAAFF55F0,2) 
	#----------       = "10101010111111110101010111110000"
	TEST_NAME("1")
	SPUTS_NUM_BASEI(buffer, 0xAAFF55F0, BASE_2)
	ASSERT_STR_EQUAL(buffer, "10101010111111110101010111110000")

	#----------  TEST sputs_num_base(1,2) 
	#----------       = "00000000000000000000000000000001"
	TEST_NAME("2")
	SPUTS_NUM_BASEI(buffer, 1, BASE_2)
	ASSERT_STR_EQUAL(buffer, "00000000000000000000000000000001")



    #-------------- PRUEBAS EN BASE 3 (TERNARIA)
	#----------  TEST sputs_num_base(0x2, 2) = "000000000000000000002"
	TEST_NAME("3")
	SPUTS_NUM_BASEI(buffer, 0x2, BASE_3)
	ASSERT_STR_EQUAL(buffer, "000000000000000000002")

	#----------  TEST sputs_num_base(0xAAFF55F0, 2) 
	#----------       = "021101221021012121220"
	TEST_NAME("4")
	SPUTS_NUM_BASEI(buffer, 0xAAFF55F0, BASE_3)
	ASSERT_STR_EQUAL(buffer, "021101221021012121220")

	#----------  TEST sputs_num_base(0xFFFFFFFF, 3) 
	#----------       = "102002022201221111210"
	TEST_NAME("5")
	SPUTS_NUM_BASEI(buffer, 0xFFFFFFFF, BASE_3)
	ASSERT_STR_EQUAL(buffer, "102002022201221111210")



	#-------------- PRUEBAS EN BASE 4 (CUATERNARIA)
	#----------  TEST sputs_num_base(0x2, 4) = "0000000000000002"
	TEST_NAME("6")
	SPUTS_NUM_BASEI(buffer, 0x2, BASE_4)
	ASSERT_STR_EQUAL(buffer, "0000000000000002")

	#----------  TEST sputs_num_base(0xAAFF55F0, 4) 
	#----------       = "2222333311113300"
	TEST_NAME("7")
	SPUTS_NUM_BASEI(buffer, 0xAAFF55F0, BASE_4)
	ASSERT_STR_EQUAL(buffer, "2222333311113300")

	#----------  TEST sputs_num_base(0xFFFFFFFF, 4) 
	#----------       = "3333333333333333"
	TEST_NAME("8")
	SPUTS_NUM_BASEI(buffer, 0xFFFFFFFF, BASE_4)
	ASSERT_STR_EQUAL(buffer, "3333333333333333")


	#-------------- PRUEBAS EN BASE 5
	#----------  TEST sputs_num_base(0x2, 5) = "00000000000002"
	TEST_NAME("9")
	SPUTS_NUM_BASEI(buffer, 0x2, BASE_5)
	ASSERT_STR_EQUAL(buffer, "00000000000002")

	#----------  TEST sputs_num_base(0xAAFF55F0, 5) 
	#----------       = "21333412013100"
	TEST_NAME("10")
	SPUTS_NUM_BASEI(buffer, 0xAAFF55F0, BASE_5)
	ASSERT_STR_EQUAL(buffer, "21333412013100")

	#----------  TEST sputs_num_base(0xFFFFFFFF, 5) 
	#----------       = "32244002423140"
	TEST_NAME("11")
	SPUTS_NUM_BASEI(buffer, 0xFFFFFFFF, BASE_5)
	ASSERT_STR_EQUAL(buffer, "32244002423140")


	#-------------- PRUEBAS EN BASE 6
	#----------  TEST sputs_num_base(0x2, 6) = "0000000000002"
	TEST_NAME("12")
	SPUTS_NUM_BASEI(buffer, 0x2, BASE_6)
	ASSERT_STR_EQUAL(buffer, "0000000000002")

	#----------  TEST sputs_num_base(0xAAFF55F0, 6) 
	#----------       = "1152401345040"
	TEST_NAME("13")
	SPUTS_NUM_BASEI(buffer, 0xAAFF55F0, BASE_6)
	ASSERT_STR_EQUAL(buffer, "1152401345040")

	#----------  TEST sputs_num_base(0xFFFFFFFF, 6) 
	#----------       = "1550104015503"
	TEST_NAME("14")
	SPUTS_NUM_BASEI(buffer, 0xFFFFFFFF, BASE_6)
	ASSERT_STR_EQUAL(buffer, "1550104015503")



	#-------------- PRUEBAS EN BASE 7
	#----------  TEST sputs_num_base(0x2, 7) = "0000000000002"
	TEST_NAME("15")
	SPUTS_NUM_BASEI(buffer, 0x2, BASE_7)
	ASSERT_STR_EQUAL(buffer, "000000000002")

	#----------  TEST sputs_num_base(0xAAFF55F0, 7) 
	#----------       = "131043624330"
	TEST_NAME("16")
	SPUTS_NUM_BASEI(buffer, 0xAAFF55F0, BASE_7)
	ASSERT_STR_EQUAL(buffer, "131043624330")

	#----------  TEST sputs_num_base(0xFFFFFFFF, 7) 
	#----------       = "211301422353"
	TEST_NAME("17")
	SPUTS_NUM_BASEI(buffer, 0xFFFFFFFF, BASE_7)
	ASSERT_STR_EQUAL(buffer, "211301422353")


	#-------------- PRUEBAS EN BASE 8
	#----------  TEST sputs_num_base(0x2, 8) = "00000000002"
	TEST_NAME("18")
	SPUTS_NUM_BASEI(buffer, 0x2, BASE_8)
	ASSERT_STR_EQUAL(buffer, "00000000002")

	#----------  TEST sputs_num_base(0xAAFF55F0, 8) 
	#----------       = "25277652760"
	TEST_NAME("19")
	SPUTS_NUM_BASEI(buffer, 0xAAFF55F0, BASE_8)
	ASSERT_STR_EQUAL(buffer, "25277652760")

	#----------  TEST sputs_num_base(0xFFFFFFFF, 8) 
	#----------       = "37777777777"
	TEST_NAME("20")
	SPUTS_NUM_BASEI(buffer, 0xFFFFFFFF, BASE_8)
	ASSERT_STR_EQUAL(buffer, "37777777777")


	#-------------- PRUEBAS EN BASE 9
	#----------  TEST sputs_num_base(0x2, 9) = "00000000002"
	TEST_NAME("21")
	SPUTS_NUM_BASEI(buffer, 0x2, BASE_9)
	ASSERT_STR_EQUAL(buffer, "00000000002")

	#----------  TEST sputs_num_base(0xAAFF55F0, 9) 
	#----------       = "07357235556"
	TEST_NAME("22")
	SPUTS_NUM_BASEI(buffer, 0xAAFF55F0, BASE_9)
	ASSERT_STR_EQUAL(buffer, "07357235556")

	#----------  TEST sputs_num_base(0xFFFFFFFF, 9) 
	#----------       = "12068657453"
	TEST_NAME("23")
	SPUTS_NUM_BASEI(buffer, 0xFFFFFFFF, BASE_9)
	ASSERT_STR_EQUAL(buffer, "12068657453")



	#-------------- PRUEBAS EN BASE 10
	#----------  TEST sputs_num_base(0x2, 10) = "0000000002"
	TEST_NAME("24")
	SPUTS_NUM_BASEI(buffer, 0x2, BASE_10)
	ASSERT_STR_EQUAL(buffer, "0000000002")

	#----------  TEST sputs_num_base(0xAAFF55F0, 10) 
	#----------       = "2868860400"
	TEST_NAME("25")
	SPUTS_NUM_BASEI(buffer, 0xAAFF55F0, BASE_10)
	ASSERT_STR_EQUAL(buffer, "2868860400")

	#----------  TEST sputs_num_base(0xFFFFFFFF, 10) 
	#----------       = "4294967295"
	TEST_NAME("26")
	SPUTS_NUM_BASEI(buffer, 0xFFFFFFFF, BASE_10)
	ASSERT_STR_EQUAL(buffer, "4294967295")



	#-------------- PRUEBAS EN BASE 11
	#----------  TEST sputs_num_base(0x2, 11) = "0000000002"
	TEST_NAME("27")
	SPUTS_NUM_BASEI(buffer, 0x2, BASE_11)
	ASSERT_STR_EQUAL(buffer, "0000000002")

	#----------  TEST sputs_num_base(0xAAFF55F0, 11) 
	#----------       = "124244030A"
	TEST_NAME("28")
	SPUTS_NUM_BASEI(buffer, 0xAAFF55F0, BASE_11)
	ASSERT_STR_EQUAL(buffer, "124244030A")

	#----------  TEST sputs_num_base(0xFFFFFFFF, 11) 
	#----------       = "1904440553"
	TEST_NAME("29")
	SPUTS_NUM_BASEI(buffer, 0xFFFFFFFF, BASE_11)
	ASSERT_STR_EQUAL(buffer, "1904440553")


	#-------------- PRUEBAS EN BASE 12
	#----------  TEST sputs_num_base(0x2, 12) = "000000002"
	TEST_NAME("30")
	SPUTS_NUM_BASEI(buffer, 0x2, BASE_12)
	ASSERT_STR_EQUAL(buffer, "000000002")

	#----------  TEST sputs_num_base(0xAAFF55F0, 12) 
	#----------       = "680938180"
	TEST_NAME("31")
	SPUTS_NUM_BASEI(buffer, 0xAAFF55F0, BASE_12)
	ASSERT_STR_EQUAL(buffer, "680938180")

	#----------  TEST sputs_num_base(0xFFFFFFFF, 12) 
	#----------       = "9BA461593"
	TEST_NAME("32")
	SPUTS_NUM_BASEI(buffer, 0xFFFFFFFF, BASE_12)
	ASSERT_STR_EQUAL(buffer, "9BA461593")



	#-------------- PRUEBAS EN BASE 13
	#----------  TEST sputs_num_base(0x2, 13) = "000000002"
	TEST_NAME("33")
	SPUTS_NUM_BASEI(buffer, 0x2, BASE_13)
	ASSERT_STR_EQUAL(buffer, "000000002")

	#----------  TEST sputs_num_base(0xAAFF55F0, 13) 
	#----------       = "36948A143"
	TEST_NAME("34")
	SPUTS_NUM_BASEI(buffer, 0xAAFF55F0, BASE_13)
	ASSERT_STR_EQUAL(buffer, "36948A143")

	#----------  TEST sputs_num_base(0xFFFFFFFF, 13) 
	#----------       = "535A79888"
	TEST_NAME("35")
	SPUTS_NUM_BASEI(buffer, 0xFFFFFFFF, BASE_13)
	ASSERT_STR_EQUAL(buffer, "535A79888")



	#-------------- PRUEBAS EN BASE 14
	#----------  TEST sputs_num_base(0x2, 14) = "000000002"
	TEST_NAME("36")
	SPUTS_NUM_BASEI(buffer, 0x2, BASE_14)
	ASSERT_STR_EQUAL(buffer, "000000002")

	#----------  TEST sputs_num_base(0xAAFF55F0, 14) 
	#----------       = "1D302B0C0"
	TEST_NAME("37")
	SPUTS_NUM_BASEI(buffer, 0xAAFF55F0, BASE_14)
	ASSERT_STR_EQUAL(buffer, "1D302B0C0")

	#----------  TEST sputs_num_base(0xFFFFFFFF, 14) 
	#----------       = "2CA5B7463"
	TEST_NAME("38")
	SPUTS_NUM_BASEI(buffer, 0xFFFFFFFF, BASE_14)
	ASSERT_STR_EQUAL(buffer, "2CA5B7463")


	#-------------- PRUEBAS EN BASE 15
	#----------  TEST sputs_num_base(0x2, 15) = "000000002"
	TEST_NAME("39")
	SPUTS_NUM_BASEI(buffer, 0x2, BASE_15)
	ASSERT_STR_EQUAL(buffer, "000000002")

	#----------  TEST sputs_num_base(0xAAFF55F0, 15) 
	#----------       = "11BCDCAA0"
	TEST_NAME("40")
	SPUTS_NUM_BASEI(buffer, 0xAAFF55F0, BASE_15)
	ASSERT_STR_EQUAL(buffer, "11BCDCAA0")

	#----------  TEST sputs_num_base(0xFFFFFFFF, 15) 
	#----------       = "1A20DCD80"
	TEST_NAME("41")
	SPUTS_NUM_BASEI(buffer, 0xFFFFFFFF, BASE_15)
	ASSERT_STR_EQUAL(buffer, "1A20DCD80")



	#-------------- PRUEBAS EN BASE 16
	#----------  TEST sputs_num_base(0x2, 16) = "00000002"
	TEST_NAME("42")
	SPUTS_NUM_BASEI(buffer, 0x2, BASE_16)
	ASSERT_STR_EQUAL(buffer, "00000002")

	#----------  TEST sputs_num_base(0xAAFF55F0, 16) 
	#----------       = "AAFF55F0"
	TEST_NAME("43")
	SPUTS_NUM_BASEI(buffer, 0xAAFF55F0, BASE_16)
	ASSERT_STR_EQUAL(buffer, "AAFF55F0")

	#----------  TEST sputs_num_base(0xFFFFFFFF, 16) 
	#----------       = "FFFFFFFF"
	TEST_NAME("44")
	SPUTS_NUM_BASEI(buffer, 0xFFFFFFFF, BASE_16)
	ASSERT_STR_EQUAL(buffer, "FFFFFFFF")


	CHECK_STATICS_REGS_END
	STACK64_POP_ALL_STATICS
	UNSTACK64
	ret
#-----------------------











#------------- Pruebas antiguas
#-----------------------
unittest_BCD_get_mask:
 #---------------------------------------
 #-- Pruebas unitarias de BCD_get_mask()
 #---------------------------------------
	STACK16

	TEST_TITTLE("----- BCD_get_mask()--------\n")

	#----------  TEST BCD_get_mask(0) = 0
	TEST_NAME("1")
	li a0, 0
	jal BCD_get_mask
	ASSERT_EQUAL(a0, 0)
	
	#---------- TEST BCD_get_mask(1) = 1
	TEST_NAME("2")
	li a0, 1
	jal BCD_get_mask
	ASSERT_EQUAL(a0, 1)
	
	#---------- TEST BCD_get_mask(2) = 0x3
	TEST_NAME("3")	
	li a0, 2
	jal BCD_get_mask
	ASSERT_EQUAL(a0, 0x3)
	
	#---------- TEST BCD_get_mask(3) = 0x7
	TEST_NAME("4")
	li a0, 3
	jal BCD_get_mask
	ASSERT_EQUAL(a0, 0x7)
	
	#---------- TEST BCD_get_mask(4) = 0xF
	TEST_NAME("5")
	li a0, 4
	jal BCD_get_mask
	ASSERT_EQUAL(a0, 0xF)
	
	#---------- TEST BCD_get_mask(5) = 0xF
	TEST_NAME("6")
	li a0, 5
	jal BCD_get_mask
	ASSERT_EQUAL(a0, 0xF)
	
	#---------- TEST BCD_get_mask(255) = 0xF
	TEST_NAME("7")
	li a0, 255
	jal BCD_get_mask
	ASSERT_EQUAL(a0, 0xF)

	CHECK_STATICS_REGS_END
	STACK64_POP_ALL_STATICS
	UNSTACK64
	ret
#------------------------------------------------

#-----------------------------
unittest_BCD_get_digit_size:
	STACK16

	TEST_TITTLE("----- BCD_get_digit_size()--------\n")

  	#-- BCD_get_digit_size(2) = 1
	TEST_NAME("1")
	BCD_GET_DIGIT_SIZE(2)
	ASSERT_EQUAL(a0, 1)

  	#-- BCD_get_digit_size(4) = 2
	TEST_NAME("2")
	BCD_GET_DIGIT_SIZE(4)
	ASSERT_EQUAL(a0, 2)

  	#-- BCD_get_digit_size(8) = 3
	TEST_NAME("3")
	BCD_GET_DIGIT_SIZE(8)
	ASSERT_EQUAL(a0, 3)

  	#-- BCD_get_digit_size(16) = 4
	TEST_NAME("4")
	BCD_GET_DIGIT_SIZE(16)
	ASSERT_EQUAL(a0, 4)

  	#-- BCD_get_digit_size(20) = 0
	TEST_NAME("5")
	BCD_GET_DIGIT_SIZE(20)
	ASSERT_EQUAL(a0, 0)

	UNSTACK16
#-----------------------------

#-----------------------------
unittest_BCD_get_number_of_digits:
	STACK16

	TEST_TITTLE("----- BCD_get_number_of_digits()--------\n")

  	#-- BCD_get_number_of_digits(4, 1) = 4
	TEST_NAME("1")
	BCD_GET_NUMBER_OF_DIGITS(4, 1)
	ASSERT_EQUAL(a0, 4)

  	#-- BCD_get_number_of_digits(4, 2) = 2
	TEST_NAME("2")
	BCD_GET_NUMBER_OF_DIGITS(4, 2)
	ASSERT_EQUAL(a0, 2)

  	#-- BCD_get_number_of_digits(4, 3) = 2
	TEST_NAME("3")
	BCD_GET_NUMBER_OF_DIGITS(4, 3)
	ASSERT_EQUAL(a0, 2)

  	#-- BCD_get_number_of_digits(4, 4) = 1
	TEST_NAME("4")
	BCD_GET_NUMBER_OF_DIGITS(4, 4)
	ASSERT_EQUAL(a0, 1)

  	#-- BCD_get_number_of_digits(8, 1) = 8
	TEST_NAME("5")
	BCD_GET_NUMBER_OF_DIGITS(8, 1)
	ASSERT_EQUAL(a0, 8)

  	#-- BCD_get_number_of_digits(8, 2) = 4
	TEST_NAME("6")
	BCD_GET_NUMBER_OF_DIGITS(8, 2)
	ASSERT_EQUAL(a0, 4)

  	#-- BCD_get_number_of_digits(8, 3) = 3
	TEST_NAME("7")
	BCD_GET_NUMBER_OF_DIGITS(8, 3)
	ASSERT_EQUAL(a0, 3)

  	#-- BCD_get_number_of_digits(8, 4) = 2
	TEST_NAME("8")
	BCD_GET_NUMBER_OF_DIGITS(8, 4)
	ASSERT_EQUAL(a0, 2)

  	#-- BCD_get_number_of_digits(16, 1) = 16
	TEST_NAME("9")
	BCD_GET_NUMBER_OF_DIGITS(16, 1)
	ASSERT_EQUAL(a0, 16)

  	#-- BCD_get_number_of_digits(16, 2) = 8
	TEST_NAME("10")
	BCD_GET_NUMBER_OF_DIGITS(16, 2)
	ASSERT_EQUAL(a0, 8)

  	#-- BCD_get_number_of_digits(16, 3) = 6
	TEST_NAME("11")
	BCD_GET_NUMBER_OF_DIGITS(16, 3)
	ASSERT_EQUAL(a0, 6)

  	#-- BCD_get_number_of_digits(16, 4) = 4
	TEST_NAME("12")
	BCD_GET_NUMBER_OF_DIGITS(16, 4)
	ASSERT_EQUAL(a0, 4)

  	#-- BCD_get_number_of_digits(32, 1) = 32
	TEST_NAME("13")
	BCD_GET_NUMBER_OF_DIGITS(32, 1)
	ASSERT_EQUAL(a0, 32)

  	#-- BCD_get_number_of_digits(32, 2) = 16
	TEST_NAME("14")
	BCD_GET_NUMBER_OF_DIGITS(32, 2)
	ASSERT_EQUAL(a0, 16)

  	#-- BCD_get_number_of_digits(32, 3) = 11
	TEST_NAME("15")
	BCD_GET_NUMBER_OF_DIGITS(32, 3)
	ASSERT_EQUAL(a0, 11)

  	#-- BCD_get_number_of_digits(32, 4) = 8
	TEST_NAME("16")
	BCD_GET_NUMBER_OF_DIGITS(32, 4)
	ASSERT_EQUAL(a0, 8)

	UNSTACK16
#-----------------------------

#-----------------------------
unittest_BCD_get_digit_pos:
	STACK16

	TEST_TITTLE("----- BCD_get_digit_pos()--------\n")

	# -- BCD_get_digit_pos(0, 1) = 0
	TEST_NAME("1")
	BCD_GET_DIGIT_POS(0, 1)
	ASSERT_EQUAL(a0, 0)

	# -- BCD_get_digit_pos(0, 3) = 0
	TEST_NAME("2")
	BCD_GET_DIGIT_POS(0, 3)
	ASSERT_EQUAL(a0, 0)

	# -- BCD_get_digit_pos(0, 4) = 0
	TEST_NAME("3")
	BCD_GET_DIGIT_POS(0, 4)
	ASSERT_EQUAL(a0, 0)

	# -- BCD_get_digit_pos(1, 1) = 1
	TEST_NAME("4")
	BCD_GET_DIGIT_POS(1, 1)
	ASSERT_EQUAL(a0, 1)

	# -- BCD_get_digit_pos(1, 3) = 3
	TEST_NAME("5")
	BCD_GET_DIGIT_POS(1, 3)
	ASSERT_EQUAL(a0, 3)

	# -- BCD_get_digit_pos(1, 4) = 4
	TEST_NAME("6")
	BCD_GET_DIGIT_POS(1, 4)
	ASSERT_EQUAL(a0, 4)

	# -- BCD_get_digit_pos(2, 1) = 2
	TEST_NAME("7")
	BCD_GET_DIGIT_POS(2, 1)
	ASSERT_EQUAL(a0, 2)

	# -- BCD_get_digit_pos(2, 3) = 6
	TEST_NAME("8")
	BCD_GET_DIGIT_POS(2, 3)
	ASSERT_EQUAL(a0, 6)
	
	# -- BCD_get_digit_pos(2, 4) = 8
	TEST_NAME("9")
	BCD_GET_DIGIT_POS(2, 4)
	ASSERT_EQUAL(a0, 8)

	# -- BCD_get_digit_pos(31, 1) = 31
	TEST_NAME("10")
	BCD_GET_DIGIT_POS(31, 1)
	ASSERT_EQUAL(a0, 31)

	# -- BCD_get_digit_pos(10, 3) = 30
	TEST_NAME("11")
	BCD_GET_DIGIT_POS(10, 3)
	ASSERT_EQUAL(a0, 30)

	# -- BCD_get_digit_pos(7, 4) = 28
	TEST_NAME("12")
	BCD_GET_DIGIT_POS(7, 4)
	ASSERT_EQUAL(a0, 28)

	# -- BCD_get_digit_pos(3, 3) = 9
	TEST_NAME("13")
	BCD_GET_DIGIT_POS(3, 3)
	ASSERT_EQUAL(a0, 9)

	UNSTACK16
#-----------------------------

#-----------------------------
unittest_BCD_get_digit:
	STACK16

	TEST_TITTLE("----- BCD_get_digit()--------\n")

	#-- BCD_get_digit(0xCAFEBACA, 7, 4) = 0xC
	TEST_NAME("1")
	BCD_GET_DIGIT(0xCAFEBACA, 7, 4)
	ASSERT_EQUAL(a0, 0xC)

	#-- BCD_get_digit(0xCAFEBACA, 6, 4) = 0xA
	TEST_NAME("2")
	BCD_GET_DIGIT(0xCAFEBACA, 6, 4)
	ASSERT_EQUAL(a0, 0xA)

	#-- BCD_get_digit(0xCAFEBACA, 3, 4) = 0xB
	TEST_NAME("3")
	BCD_GET_DIGIT(0xCAFEBACA, 3, 4)
	ASSERT_EQUAL(a0, 0xB)

	#-- BCD_get_digit(0xCAFEBACA, 0, 4) = 0xA
	TEST_NAME("4")
	BCD_GET_DIGIT(0xCAFEBACA, 0, 4)
	ASSERT_EQUAL(a0, 0xA)

	#-- 0xCAFEBACA = 0o31277535312
	#-- BCD_get_digit(0o31277535312, 10, 3) = 0o3
	TEST_NAME("5")
	BCD_GET_DIGIT(0xCAFEBACA, 10, 3)
	ASSERT_EQUAL(a0, 0x3)

	#-- 0xCAFEBACA = 0o31277535312
	#-- BCD_get_digit(0xCAFEBACA, 9, 3) = 0o1	
	TEST_NAME("6")
	BCD_GET_DIGIT(0xCAFEBACA, 9, 3)
	ASSERT_EQUAL(a0, 0x1)

	#-- 0xCAFEBACA = 0o31277535312
	#-- BCD_get_digit(0xCAFEBACA, 7, 3) = 0o7
	TEST_NAME("7")
	BCD_GET_DIGIT(0xCAFEBACA, 7, 3)
	ASSERT_EQUAL(a0, 0x7)

	#-- 0xCAFEBACA = 0o31277535312
	#-- BCD_get_digit(0xCAFEBACA, 5, 3) = 0o5
	TEST_NAME("8")
	BCD_GET_DIGIT(0xCAFEBACA, 5, 3)
	ASSERT_EQUAL(a0, 0x5)

	#-- 0xCAFEBACA = 0o31277535312
	#-- BCD_get_digit(0xCAFEBACA, 3, 3) = 0o5
	TEST_NAME("9")
	BCD_GET_DIGIT(0xCAFEBACA, 3, 3)
	ASSERT_EQUAL(a0, 0x5)

	#-- 0xCAFEBACA = 0o31277535312
	#-- BCD_get_digit(0xCAFEBACA, 1, 3) = 0o1
	TEST_NAME("10")
	BCD_GET_DIGIT(0xCAFEBACA, 1, 3)
	ASSERT_EQUAL(a0, 0x1)

	#-- 0xCAFEBACA = 0o31277535312
	#-- BCD_get_digit(0xCAFEBACA, 0, 3) = 0o2
	TEST_NAME("11")
	BCD_GET_DIGIT(0xCAFEBACA, 0, 3)
	ASSERT_EQUAL(a0, 0x2)

	#-- BCD_get_digit(0xDEADBEEF, 31, 1) = 1
	TEST_NAME("12")
	BCD_GET_DIGIT(0xDEADBEEF, 31, 1)
	ASSERT_EQUAL(a0, 0x1)

	#-- BCD_get_digit(0xDEADBEEF, 29, 1) = 0
	TEST_NAME("13")
	BCD_GET_DIGIT(0xDEADBEEF, 29, 1)
	ASSERT_EQUAL(a0, 0x0)

	#-- BCD_get_digit(0xDEADBEEF, 16, 1) = 1
	TEST_NAME("14")
	BCD_GET_DIGIT(0xDEADBEEF, 16, 1)
	ASSERT_EQUAL(a0, 0x1)

	#-- BCD_get_digit(0xDEADBEEF, 15, 1) = 1
	TEST_NAME("15")
	BCD_GET_DIGIT(0xDEADBEEF, 15, 1)
	ASSERT_EQUAL(a0, 0x1)

	#-- BCD_get_digit(0xDEADBEEF, 4, 1) = 0
	TEST_NAME("16")
	BCD_GET_DIGIT(0xDEADBEEF, 4, 1)
	ASSERT_EQUAL(a0, 0x0)

	#-- BCD_get_digit(0xDEADBEEF, 1, 1) = 1
	TEST_NAME("17")
	BCD_GET_DIGIT(0xDEADBEEF, 1, 1)
	ASSERT_EQUAL(a0, 0x1)

	#-- BCD_get_digit(0xDEADBEEE, 0, 1) = 0
	TEST_NAME("18")
	BCD_GET_DIGIT(0xDEADBEEE, 0, 1)
	ASSERT_EQUAL(a0, 0x0)

	UNSTACK16

#-----------------------------

#-----------------------------
unittest_sputs_number_base_bin:
	STACK16

	TEST_TITTLE("----- sputs_number_base()--[BIN]----\n")

	#--  sputs_number_base(buffer, 0x0, 4, 2) --> "0000"
	TEST_NAME("1")
	SPUTS_NUMBER_BASE(buffer, 0x0, 4, 2)
	ASSERT_STR_EQUAL(buffer, "0000")

	#--  sputs_number_base(buffer, 0x1, 4, 2) --> "0001"
	TEST_NAME("2")
	SPUTS_NUMBER_BASE(buffer, 0x1, 4, 2)
	ASSERT_STR_EQUAL(buffer, "0001")

	#--  sputs_number_base(buffer, 0xA, 4, 2) --> "1010"
	TEST_NAME("3")
	SPUTS_NUMBER_BASE(buffer, 0xA, 4, 2)
	ASSERT_STR_EQUAL(buffer, "1010")

	#--  sputs_number_base(buffer, 0xF, 4, 2) --> "1111"
	TEST_NAME("4")
	SPUTS_NUMBER_BASE(buffer, 0xF, 4, 2)
	ASSERT_STR_EQUAL(buffer, "1111")

	#--  sputs_number_base(buffer, 0x00, 8, 2) --> "00000000"
	TEST_NAME("5")
	SPUTS_NUMBER_BASE(buffer, 0x00, 8, 2)
	ASSERT_STR_EQUAL(buffer, "00000000")

	#--  sputs_number_base(buffer, 0x55, 8, 2) --> "01010101"
	TEST_NAME("6")
	SPUTS_NUMBER_BASE(buffer, 0x55, 8, 2)
	ASSERT_STR_EQUAL(buffer, "01010101")

	#--  sputs_number_base(buffer, 0xAA, 8, 2) --> "10101010"
	TEST_NAME("7")
	SPUTS_NUMBER_BASE(buffer, 0xAA, 8, 2)
	ASSERT_STR_EQUAL(buffer, "10101010")

	#--  sputs_number_base(buffer, 0xFF, 8, 2) --> "11111111"
	TEST_NAME("8")
	SPUTS_NUMBER_BASE(buffer, 0xFF, 8, 2)
	ASSERT_STR_EQUAL(buffer, "11111111")

	#--  sputs_number_base(buffer, 0x000, 12, 2) --> "000000000000"
	TEST_NAME("9")
	SPUTS_NUMBER_BASE(buffer, 0x000, 12, 2)
	ASSERT_STR_EQUAL(buffer, "000000000000")

	#--  sputs_number_base(buffer, 0xAAA, 12, 2) --> "101010101010"
	TEST_NAME("10")
	SPUTS_NUMBER_BASE(buffer, 0xAAA, 12, 2)
	ASSERT_STR_EQUAL(buffer, "101010101010")

	#--  sputs_number_base(buffer, 0xFFF, 12, 2) --> "111111111111"
	TEST_NAME("11")
	SPUTS_NUMBER_BASE(buffer, 0xFFF, 12, 2)
	ASSERT_STR_EQUAL(buffer, "111111111111")

	#--  sputs_number_base(buffer, 0x0000, 16, 2) --> "0000000000000000"
	TEST_NAME("12")
	SPUTS_NUMBER_BASE(buffer, 0x0000, 16, 2)
	ASSERT_STR_EQUAL(buffer, "0000000000000000")

	#--  sputs_number_base(buffer, 0x5555, 16, 2) --> "0101010101010101"
	TEST_NAME("13")
	SPUTS_NUMBER_BASE(buffer, 0x5555, 16, 2)
	ASSERT_STR_EQUAL(buffer, "0101010101010101")

	#--  sputs_number_base(buffer, 0xAAAA, 16, 2) --> "1010101010101010"
	TEST_NAME("14")
	SPUTS_NUMBER_BASE(buffer, 0xAAAA, 16, 2)
	ASSERT_STR_EQUAL(buffer, "1010101010101010")

	#--  sputs_number_base(buffer, 0xFFFF, 16, 2) --> "1111111111111111"
	TEST_NAME("15")
	SPUTS_NUMBER_BASE(buffer, 0xFFFF, 16, 2)
	ASSERT_STR_EQUAL(buffer, "1111111111111111")

	#--  sputs_number_base(buffer, 0x00000000, 32, 2) --> "00000000000000000000000000000000"
	TEST_NAME("16")
	SPUTS_NUMBER_BASE(buffer, 0x00000000, 32, 2)
	ASSERT_STR_EQUAL(buffer, "00000000000000000000000000000000")

	#--  sputs_number_base(buffer, 0x55555555, 32, 2) --> "01010101010101010101010101010101"
	TEST_NAME("17")
	SPUTS_NUMBER_BASE(buffer, 0x55555555, 32, 2)
	ASSERT_STR_EQUAL(buffer, "01010101010101010101010101010101")

	#--  sputs_number_base(buffer, 0xAAAAAAAA, 32, 2) --> "10101010101010101010101010101010"
	TEST_NAME("18")
	SPUTS_NUMBER_BASE(buffer, 0xAAAAAAAA, 32, 2)
	ASSERT_STR_EQUAL(buffer, "10101010101010101010101010101010")

	#--  sputs_number_base(buffer, 0xFFFFFFFF, 32, 2) --> "1111111111111111111111111111111"
	TEST_NAME("19")
	SPUTS_NUMBER_BASE(buffer, 0xFFFFFFFF, 32, 2)
	ASSERT_STR_EQUAL(buffer, "11111111111111111111111111111111")

	UNSTACK16
#-----------------------------

#-----------------------------
unittest_sputs_number_base_cuat:
	STACK16

	TEST_TITTLE("----- sputs_number_base()--[CUAT]----\n")

	#--  sputs_number_base(buffer, 0x0, 4, 4) --> "00"
	TEST_NAME("1")
	SPUTS_NUMBER_BASE(buffer, 0x0, 4, 4)
	ASSERT_STR_EQUAL(buffer, "00")

	#--  sputs_number_base(buffer, 0x1, 4, 4) --> "01"
	TEST_NAME("2")
	SPUTS_NUMBER_BASE(buffer, 0x1, 4, 4)
	ASSERT_STR_EQUAL(buffer, "01")

	#--  sputs_number_base(buffer, 0xA, 4, 4) --> "22"
	TEST_NAME("3")
	SPUTS_NUMBER_BASE(buffer, 0xA, 4, 4)
	ASSERT_STR_EQUAL(buffer, "22")

	#--  sputs_number_base(buffer, 0xF, 4, 4) --> "33"
	TEST_NAME("4")
	SPUTS_NUMBER_BASE(buffer, 0xF, 4, 4)
	ASSERT_STR_EQUAL(buffer, "33")

	#--  sputs_number_base(buffer, 0x00, 8, 4) --> "0000"
	TEST_NAME("5")
	SPUTS_NUMBER_BASE(buffer, 0x00, 8, 4)
	ASSERT_STR_EQUAL(buffer, "0000")

	#--  sputs_number_base(buffer, 0x55, 8, 4) --> "1111"
	TEST_NAME("6")
	SPUTS_NUMBER_BASE(buffer, 0x55, 8, 4)
	ASSERT_STR_EQUAL(buffer, "1111")

	#--  sputs_number_base(buffer, 0xAA, 8, 4) --> "2222"
	TEST_NAME("7")
	SPUTS_NUMBER_BASE(buffer, 0xAA, 8, 4)
	ASSERT_STR_EQUAL(buffer, "2222")

	#--  sputs_number_base(buffer, 0xFF, 8, 4) --> "3333"
	TEST_NAME("8")
	SPUTS_NUMBER_BASE(buffer, 0xFF, 8, 4)
	ASSERT_STR_EQUAL(buffer, "3333")

	#--  sputs_number_base(buffer, 0x000, 12, 4) --> "000000"
	TEST_NAME("9")
	SPUTS_NUMBER_BASE(buffer, 0x000, 12, 4)
	ASSERT_STR_EQUAL(buffer, "000000")

	#--  sputs_number_base(buffer, 0xAAA, 12, 4) --> "222222"
	TEST_NAME("10")
	SPUTS_NUMBER_BASE(buffer, 0xAAA, 12, 4)
	ASSERT_STR_EQUAL(buffer, "222222")

	#--  sputs_number_base(buffer, 0xFFF, 12, 4) --> "333333"
	TEST_NAME("11")
	SPUTS_NUMBER_BASE(buffer, 0xFFF, 12, 4)
	ASSERT_STR_EQUAL(buffer, "333333")

	#--  sputs_number_base(buffer, 0x0000, 16, 4) --> "00000000"
	TEST_NAME("12")
	SPUTS_NUMBER_BASE(buffer, 0x0000, 16, 4)
	ASSERT_STR_EQUAL(buffer, "00000000")

	#--  sputs_number_base(buffer, 0x5555, 16, 4) --> "11111111"
	TEST_NAME("13")
	SPUTS_NUMBER_BASE(buffer, 0x5555, 16, 4)
	ASSERT_STR_EQUAL(buffer, "11111111")

	#--  sputs_number_base(buffer, 0xAAAA, 16, 4) --> "22222222"
	TEST_NAME("14")
	SPUTS_NUMBER_BASE(buffer, 0xAAAA, 16, 4)
	ASSERT_STR_EQUAL(buffer, "22222222")

	#--  sputs_number_base(buffer, 0xFFFF, 16, 4) --> "33333333"
	TEST_NAME("15")
	SPUTS_NUMBER_BASE(buffer, 0xFFFF, 16, 4)
	ASSERT_STR_EQUAL(buffer, "33333333")

	#--  sputs_number_base(buffer, 0x00000000, 32, 4) --> "0000000000000000"
	TEST_NAME("16")
	SPUTS_NUMBER_BASE(buffer, 0x00000000, 32, 4)
	ASSERT_STR_EQUAL(buffer, "0000000000000000")

	#--  sputs_number_base(buffer, 0x55555555, 32, 4) --> "1111111111111111"
	TEST_NAME("17")
	SPUTS_NUMBER_BASE(buffer, 0x55555555, 32, 4)
	ASSERT_STR_EQUAL(buffer, "1111111111111111")

	#--  sputs_number_base(buffer, 0xAAAAAAAA, 32, 4) --> "2222222222222222"
	TEST_NAME("18")
	SPUTS_NUMBER_BASE(buffer, 0xAAAAAAAA, 32, 4)
	ASSERT_STR_EQUAL(buffer, "2222222222222222")

	#--  sputs_number_base(buffer, 0xFFFFFFFF, 32, 4) --> "3333333333333333"
	TEST_NAME("19")
	SPUTS_NUMBER_BASE(buffer, 0xFFFFFFFF, 32, 4)
	ASSERT_STR_EQUAL(buffer, "3333333333333333")

	UNSTACK16

#-----------------------------

#-----------------------------
unittest_sputs_number_base_oct:
	STACK16

	TEST_TITTLE("----- sputs_number_base()--[OCT]----\n")

	#--  sputs_number_base(buffer, 0x0, 3, 8) --> "0"
	TEST_NAME("1")
	SPUTS_NUMBER_BASE(buffer, 0x0, 3, 8)
	ASSERT_STR_EQUAL(buffer, "0")

	#--  sputs_number_base(buffer, 0x1, 3, 8) --> "1"
	TEST_NAME("2")
	SPUTS_NUMBER_BASE(buffer, 0x1, 3, 8)
	ASSERT_STR_EQUAL(buffer, "1")

	#--  sputs_number_base(buffer, 0x3, 3, 8) --> "3"
	TEST_NAME("3")
	SPUTS_NUMBER_BASE(buffer, 0x3, 3, 8)
	ASSERT_STR_EQUAL(buffer, "3")

	#--  sputs_number_base(buffer, 0x7, 3, 8) --> "7"
	TEST_NAME("4")
	SPUTS_NUMBER_BASE(buffer, 0x7, 3, 8)
	ASSERT_STR_EQUAL(buffer, "7")

	#--  sputs_number_base(buffer, 0x00, 6, 8) --> "00"
	TEST_NAME("5")
	SPUTS_NUMBER_BASE(buffer, 0x00, 6, 8)
	ASSERT_STR_EQUAL(buffer, "00")

	#--  sputs_number_base(buffer, 0x55, 6, 8) --> "25"
	TEST_NAME("6")
	SPUTS_NUMBER_BASE(buffer, 0x55, 6, 8)
	ASSERT_STR_EQUAL(buffer, "25")

	#--  sputs_number_base(buffer, 0xAA, 6, 8) --> "52"
	TEST_NAME("7")
	SPUTS_NUMBER_BASE(buffer, 0xAA, 6, 8)
	ASSERT_STR_EQUAL(buffer, "52")

	#--  sputs_number_base(buffer, 0xFF, 6, 8) --> "77"
	TEST_NAME("8")
	SPUTS_NUMBER_BASE(buffer, 0xFF, 6, 8)
	ASSERT_STR_EQUAL(buffer, "77")

	#--  sputs_number_base(buffer, 0x000, 12, 8) --> "000"
	TEST_NAME("9")
	SPUTS_NUMBER_BASE(buffer, 0x000, 12, 8)
	ASSERT_STR_EQUAL(buffer, "0000")

	#--  sputs_number_base(buffer, 0xAAA, 12, 8) --> "5252"
	TEST_NAME("10")
	SPUTS_NUMBER_BASE(buffer, 0xAAA, 12, 8)
	ASSERT_STR_EQUAL(buffer, "5252")

	#--  sputs_number_base(buffer, 0xFFF, 12, 8) --> "1777"
	TEST_NAME("11")
	SPUTS_NUMBER_BASE(buffer, 0xFFF, 12, 8)
	ASSERT_STR_EQUAL(buffer, "7777")

	#--  sputs_number_base(buffer, 0x0000, 16, 8) --> "000000"
	TEST_NAME("12")
	SPUTS_NUMBER_BASE(buffer, 0x0000, 16, 8)
	ASSERT_STR_EQUAL(buffer, "000000")

	#--  sputs_number_base(buffer, 0x5555, 16, 8) --> "125252"
	TEST_NAME("13")
	SPUTS_NUMBER_BASE(buffer, 0x5555, 16, 8)
	ASSERT_STR_EQUAL(buffer, "052525")

	#--  sputs_number_base(buffer, 0xAAAA, 16, 8) --> "125252"
	TEST_NAME("14")
	SPUTS_NUMBER_BASE(buffer, 0xAAAA, 16, 8)
	ASSERT_STR_EQUAL(buffer, "125252")

	#--  sputs_number_base(buffer, 0xFFFF, 16, 8) --> "177777"
	TEST_NAME("15")
	SPUTS_NUMBER_BASE(buffer, 0xFFFF, 16, 8)
	ASSERT_STR_EQUAL(buffer, "177777")

	#--  sputs_number_base(buffer, 0x00000000, 32, 8) --> "00000000000"
	TEST_NAME("16")
	SPUTS_NUMBER_BASE(buffer, 0x00000000, 32, 8)
	ASSERT_STR_EQUAL(buffer, "00000000000")

	#--  sputs_number_base(buffer, 0x55555555, 32, 8) --> "12525252525"
	TEST_NAME("17")
	SPUTS_NUMBER_BASE(buffer, 0x55555555, 32, 8)
	ASSERT_STR_EQUAL(buffer, "12525252525")

	#--  sputs_number_base(buffer, 0xAAAAAAAA, 32, 8) --> "52525252525"
	TEST_NAME("18")
	SPUTS_NUMBER_BASE(buffer, 0xAAAAAAAA, 32, 8)
	ASSERT_STR_EQUAL(buffer, "25252525252")

	#--  sputs_number_base(buffer, 0xFFFFFFFF, 32, 8) --> "77777777777"
	TEST_NAME("19")
	SPUTS_NUMBER_BASE(buffer, 0xFFFFFFFF, 32, 8)
	ASSERT_STR_EQUAL(buffer, "37777777777")

	UNSTACK16
#-----------------------------

#-----------------------------
unittest_sputs_number_base_hex:
	STACK16

	TEST_TITTLE("----- sputs_number_base()--[HEX]----\n")

	#--  sputs_number_base(buffer, 0x0, 4, 16) --> "0"
	TEST_NAME("1")
	SPUTS_NUMBER_BASE(buffer, 0x0, 4, 16)
	ASSERT_STR_EQUAL(buffer, "0")

	#--  sputs_number_base(buffer, 0x1, 4, 16) --> "1"
	TEST_NAME("2")
	SPUTS_NUMBER_BASE(buffer, 0x1, 4, 16)
	ASSERT_STR_EQUAL(buffer, "1")

	#--  sputs_number_base(buffer, 0xA, 4, 16) --> "A"
	TEST_NAME("3")
	SPUTS_NUMBER_BASE(buffer, 0xA, 4, 16)
	ASSERT_STR_EQUAL(buffer, "A")

	#--  sputs_number_base(buffer, 0xF, 4, 16) --> "F"
	TEST_NAME("4")
	SPUTS_NUMBER_BASE(buffer, 0xF, 4, 16)
	ASSERT_STR_EQUAL(buffer, "F")

	#--  sputs_number_base(buffer, 0x00, 8, 16) --> "00"
	TEST_NAME("5")
	SPUTS_NUMBER_BASE(buffer, 0x00, 8, 16)
	ASSERT_STR_EQUAL(buffer, "00")

	#--  sputs_number_base(buffer, 0x55, 8, 16) --> "55"
	TEST_NAME("6")
	SPUTS_NUMBER_BASE(buffer, 0x55, 8, 16)
	ASSERT_STR_EQUAL(buffer, "55")
	
	#--  sputs_number_base(buffer, 0xAA, 8, 16) --> "AA"
	TEST_NAME("7")
	SPUTS_NUMBER_BASE(buffer, 0xAA, 8, 16)
	ASSERT_STR_EQUAL(buffer, "AA")

	#--  sputs_number_base(buffer, 0xFF, 8, 16) --> "FF"
	TEST_NAME("8")
	SPUTS_NUMBER_BASE(buffer, 0xFF, 8, 16)
	ASSERT_STR_EQUAL(buffer, "FF")

	#--  sputs_number_base(buffer, 0x000, 12, 16) --> "000"
	TEST_NAME("9")
	SPUTS_NUMBER_BASE(buffer, 0x000, 12, 16)
	ASSERT_STR_EQUAL(buffer, "000")

	#--  sputs_number_base(buffer, 0xAAA, 12, 16) --> "AAA"
	TEST_NAME("10")
	SPUTS_NUMBER_BASE(buffer, 0xAAA, 12, 16)
	ASSERT_STR_EQUAL(buffer, "AAA")

	#--  sputs_number_base(buffer, 0xFFF, 12, 16) --> "FFF"
	TEST_NAME("11")
	SPUTS_NUMBER_BASE(buffer, 0xFFF, 12, 16)
	ASSERT_STR_EQUAL(buffer, "FFF")

	#--  sputs_number_base(buffer, 0x0000, 16, 16) --> "0000"
	TEST_NAME("12")
	SPUTS_NUMBER_BASE(buffer, 0x0000, 16, 16)
	ASSERT_STR_EQUAL(buffer, "0000")

	#--  sputs_number_base(buffer, 0x5555, 16, 16) --> "5555"
	TEST_NAME("13")
	SPUTS_NUMBER_BASE(buffer, 0x5555, 16, 16)
	ASSERT_STR_EQUAL(buffer, "5555")

	#--  sputs_number_base(buffer, 0xAAAA, 16, 16) --> "AAAA"
	TEST_NAME("14")
	SPUTS_NUMBER_BASE(buffer, 0xAAAA, 16, 16)
	ASSERT_STR_EQUAL(buffer, "AAAA")

	#--  sputs_number_base(buffer, 0xFFFF, 16, 16) --> "FFFF"
	TEST_NAME("15")
	SPUTS_NUMBER_BASE(buffer, 0xFFFF, 16, 16)
	ASSERT_STR_EQUAL(buffer, "FFFF")

	#--  sputs_number_base(buffer, 0x00000000, 32, 16) --> "00000000"
	TEST_NAME("16")
	SPUTS_NUMBER_BASE(buffer,	0x00000000, 32, 16)
	ASSERT_STR_EQUAL(buffer, "00000000")

	#--  sputs_number_base(buffer, 0x55555555, 32, 16) --> "55555555"
	TEST_NAME("17")
	SPUTS_NUMBER_BASE(buffer, 0x55555555, 32, 16)
	ASSERT_STR_EQUAL(buffer, "55555555")

	#--  sputs_number_base(buffer, 0xAAAAAAAA, 32, 16) --> "AAAAAAAA"
	TEST_NAME("18")
	SPUTS_NUMBER_BASE(buffer, 0xAAAAAAAA, 32, 16)
	ASSERT_STR_EQUAL(buffer, "AAAAAAAA")

	#--  sputs_number_base(buffer, 0xFFFFFFFF, 32, 16) --> "FFFFFFFF"
	TEST_NAME("19")
	SPUTS_NUMBER_BASE(buffer, 0xFFFFFFFF, 32, 16)
	ASSERT_STR_EQUAL(buffer, "FFFFFFFF")

	UNSTACK16
#-----------------------------


#-----------------------------
unittest_BCD_set_digit:
	STACK16

	TEST_TITTLE("----- BCD_set_digit(value, ndig, bcd)-------\n")

 	#--   BCD_set_digit(0x0, 0, 0xA) --> 0x0000_000A
	TEST_NAME("1")
	BCD_SET_DIGIT(0x0, 0, 0xA)
	ASSERT_EQUAL(a0, 0x0000000A)

 	#--   BCD_set_digit(0xFFFFFFFF, 0, 0xA) --> 0xFFFFFFFA
	TEST_NAME("2")
	BCD_SET_DIGIT(0xFFFFFFFF, 0, 0xA)
	ASSERT_EQUAL(a0, 0xFFFFFFFA)

 	#--   BCD_set_digit(0x00000000, 1, 0x5) --> 0x00000050
	TEST_NAME("3")
	BCD_SET_DIGIT(0x00000000, 1, 0x5)
	ASSERT_EQUAL(a0, 0x00000050)

 	#--   BCD_set_digit(0xCAFEBACA, 1, 0x5) --> 0xCAFEBA5A
	TEST_NAME("4")
	BCD_SET_DIGIT(0xCAFEBACA, 1, 0x5)
	ASSERT_EQUAL(a0, 0xCAFEBA5A)

 	#--   BCD_set_digit(0x00000000, 2, 0xF) --> 0x00000F00
	TEST_NAME("5")
	BCD_SET_DIGIT(0x00000000, 2, 0xF)
	ASSERT_EQUAL(a0, 0x00000F00)

 	#--   BCD_set_digit(0xDEADBEEF, 2, 0x0) --> 0xDEADB0EF
	TEST_NAME("6")
	BCD_SET_DIGIT(0xDEADBEEF, 2, 0x0)
	ASSERT_EQUAL(a0, 0xDEADB0EF)

 	#--   BCD_set_digit(0x00000000, 7, 0xC) --> 0xC0000000
	TEST_NAME("7")
	BCD_SET_DIGIT(0x00000000, 7, 0xC)
	ASSERT_EQUAL(a0, 0xC0000000)

 	#--   BCD_set_digit(0xCAFEBACA, 7, 0xB) --> 0xBAFEBACA 
	TEST_NAME("8")
	BCD_SET_DIGIT(0xCAFEBACA, 7, 0xB)
	ASSERT_EQUAL(a0, 0xBAFEBACA)

	UNSTACK16
#-----------------------------


#-----------------------------
unittest_sputs_uint:
	STACK16

	TEST_TITTLE("----- sputs_uint()----------------\n")

	#--  sputs_uint(buffer, 0) --> "0"
	TEST_NAME("1")
	la a0, buffer
	li a1, 0
	jal sputs_uint
	ASSERT_STR_EQUAL(buffer, "0")

	#--  sputs_uint(buffer, 1) --> "1"
	TEST_NAME("2")
	la a0, buffer
	li a1, 1
	jal sputs_uint
	ASSERT_STR_EQUAL(buffer, "1")

	#--  sputs_uint(buffer, 9) --> "9"
	TEST_NAME("3")
	la a0, buffer
	li a1, 9
	jal sputs_uint
	ASSERT_STR_EQUAL(buffer, "9")

	#--  sputs_uint(buffer, 10) --> "10"
	TEST_NAME("4")
	la a0, buffer
	li a1, 10
	jal sputs_uint
	ASSERT_STR_EQUAL(buffer, "10")

	#--  sputs_uint(buffer, 0x80) --> "128"
	TEST_NAME("5")
	la a0, buffer
	li a1, 0x80
	jal sputs_uint
	ASSERT_STR_EQUAL(buffer, "128")

	#--  sputs_uint(buffer, 0x8000) --> "32768"
	TEST_NAME("6")
	la a0, buffer
	li a1, 0x8000
	jal sputs_uint
	ASSERT_STR_EQUAL(buffer, "32768")

	#--  sputs_uint(buffer, 0x80000000) --> "2147483648"
	TEST_NAME("7")
	la a0, buffer
	li a1, 0x80000000
	jal sputs_uint
	ASSERT_STR_EQUAL(buffer, "2147483648")

	#--  sputs_uint(buffer, 0xFFFFFFFF) --> "4294967295"
	TEST_NAME("8")
	la a0, buffer
	li a1, 0xFFFFFFFF
	jal sputs_uint
	ASSERT_STR_EQUAL(buffer, "4294967295")

	#--  sputs_uint(buffer, 0xCAFEBACA) --> "3405691594"
	TEST_NAME("9")
	la a0, buffer
	li a1, 0xCAFEBACA
	jal sputs_uint
	ASSERT_STR_EQUAL(buffer, "3405691594")

	UNSTACK16
#-----------------------------


