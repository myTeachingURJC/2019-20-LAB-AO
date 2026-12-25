#------------------------------------------------
#-- Pruebas unitarias de la biblioteca STDIO
#------------------------------------------------

    .include "so.h"
    .include "stack.h"
    .include "bcd.h"
    .include "unittest.h"


	#-- Longitud maxima del buffer de pruebas
	.eqv MAX 256

	#-- Constantes relacionadas con la BASE
	.eqv BINARIO 2
	.eqv OCTAL   8
	.eqv DECIMAL 10
	.eqv HEXADECIMAL 16
	

	.data
	#-- Buffer de prueba para imprimir
buffer_str: .space MAX

	#-- Buffer para guardar un numero BCD DESEMPAQUETADO
buffer_bcd: .space MAX_BCD_BUFFER

    .text

    #-------------------------
    #-- TESTS UNITARIOS
    #-------------------------
    jal unittest_BCD_to_ascii
	jal unittest_unpackedBCD_to_string
	jal unittest_unpackedBCD_skip_leading_0s
	jal unittest_u32_to_unpackedBCD
	jal unittest_BCD_get_digit_size
	jal unittest_BCD_get_max_digits

	#-- Indicar que test OK
	TEST_SUCCESS

    #-- Terminar
    EXIT

#-----------------------------
unittest_BCD_to_ascii:
	STACK64
    STACK64_PUSH_ALL_STATICS
	CHECK_STATICS_REGS_BEGIN
	CHECK_SP_BEGIN(0x38)

	TEST_TITTLE_BIG("BCD_to_ASCII()")

	#-- BCD_to_ASCII(0) = '0'
	TEST_NAME("1")
	BCD_TO_ASCII(0)
	ASSERT_EQUAL(a0, '0')

	#-- BCD_to_ASCII(1) = '1'
	TEST_NAME("2")
	BCD_TO_ASCII(1)
	ASSERT_EQUAL(a0, '1')

	#-- BCD_to_ASCII(9) = '9'
	TEST_NAME("3")
	BCD_TO_ASCII(9)
	ASSERT_EQUAL(a0, '9')

	#-- BCD_to_ASCII(10) = 'A'
	TEST_NAME("4")
	BCD_TO_ASCII(10)
	ASSERT_EQUAL(a0, 'A')

	#-- BCD_to_ASCII(11) = 'B'
	TEST_NAME("5")
	BCD_TO_ASCII(11)
	ASSERT_EQUAL(a0, 'B')	

	#-- BCD_to_ASCII(15) = 'F'
	TEST_NAME("6")
	BCD_TO_ASCII(15)
	ASSERT_EQUAL(a0, 'F')

    #---- Comprobar que solo se tienen en cuenta los 4
    #---- bits de menor peso
    #-- BCD_to_ASCII(0x10) = '0'
    TEST_NAME("7")
    BCD_TO_ASCII(0x10)
    ASSERT_EQUAL(a0, '0')

    TEST_NAME("8")
    BCD_TO_ASCII(0x5F)
    ASSERT_EQUAL(a0, 'F')

	

	CHECK_SP_END(0x38)
	CHECK_STATICS_REGS_END
	STACK64_POP_ALL_STATICS
	UNSTACK64
#-----------------------------

#-----------------------------
unittest_unpackedBCD_to_string:

    #-- Numeros BCD desempaquetados de prueba
	.data
 bcd1:  .byte 0, UNPACKED_BCD_END
 bcd2:  .byte 2, 0, 2, 6, UNPACKED_BCD_END
 bcd3:  .byte 0, 1, 2, 3, 4, 5, 6, 7, 8, 9,
             0xA, 0xB, 0xC, 0xD, 0xE, 0xF, UNPACKED_BCD_END
 bcd4:  .byte 0xC, 0xA, 0xF, 0xE, UNPACKED_BCD_END
 bcd5:  .byte 1, 0, 1, 0, 1, 0, 1, 0, UNPACKED_BCD_END
 bcd6:  .byte 0, 0, 4, 0, 0, 0, 0, 0, UNPACKED_BCD_END

	.text

	STACK64
    STACK64_PUSH_ALL_STATICS
	CHECK_STATICS_REGS_BEGIN
	CHECK_SP_BEGIN(0x38)

	TEST_TITTLE_BIG("unpackedBCD_to_string()")

	#-- unpackedBCD_to_string([0]) = "0"
	TEST_NAME("1")
	UNPACKEDBCD_TO_STRING(buffer_str, bcd1) 
	ASSERT_STR_EQUAL(buffer_str, "0")

	#-- unpackedBCD_to_string([2,0,2,6]) = "2026"
	TEST_NAME("2")
	UNPACKEDBCD_TO_STRING(buffer_str, bcd2) 
	ASSERT_STR_EQUAL(buffer_str, "2026")

	#-- unpackedBCD_to_string([0,1,2,3,4,5,6,7,8,9, 
	#--            0xA, 0xB, 0xC, 0xD, 0xE, 0xF]) = "0123456789ABCDEF"
	TEST_NAME("3")
	UNPACKEDBCD_TO_STRING(buffer_str, bcd3) 
	ASSERT_STR_EQUAL(buffer_str, "0123456789ABCDEF")

	#-- unpackedBCD_to_string([0xC, 0xA, 0xF, 0xE]) = "CAFE"
	TEST_NAME("4")
	UNPACKEDBCD_TO_STRING(buffer_str, bcd4) 
	ASSERT_STR_EQUAL(buffer_str, "CAFE")

	#-- unpackedBCD_to_string([1,0,1,0,1,0,1,0]) = "10101010"
	TEST_NAME("5")
	UNPACKEDBCD_TO_STRING(buffer_str, bcd5) 
	ASSERT_STR_EQUAL(buffer_str, "10101010")

	#-- unpackedBCD_to_string([0,0,4,0,0,0,0,0]) = "00400000"
	TEST_NAME("6")
	UNPACKEDBCD_TO_STRING(buffer_str, bcd6) 
	ASSERT_STR_EQUAL(buffer_str, "00400000")
	

	CHECK_SP_END(0x38)
	CHECK_STATICS_REGS_END
	STACK64_POP_ALL_STATICS
	UNSTACK64
#-----------------------------

#-----------------------------
unittest_unpackedBCD_skip_leading_0s:

    #-- Numeros BCD desempaquetados de prueba
	.data
 bcd7:  .byte 0, UNPACKED_BCD_END
 bcd8:  .byte 0, 0, 0, 0, UNPACKED_BCD_END
 bcd9:  .byte 8, UNPACKED_BCD_END
 bcd10: .byte 0, 8, UNPACKED_BCD_END
 bcd11: .byte 0, 0, 0, 0, 8, UNPACKED_BCD_END
 bcd12: .byte 0, 0, 0, 0xC, 0xA, 0xF, 0xE, UNPACKED_BCD_END

	.text

	STACK64
    STACK64_PUSH_ALL_STATICS
	CHECK_STATICS_REGS_BEGIN
	CHECK_SP_BEGIN(0x38)

	TEST_TITTLE_BIG("unpackedBCD_skip_leading_0s()")

	#----- Casos especiales: Comprobar que se detecta el numero BCD 0
	#-- unpackedBCD_skip_leading_0s([0]) = "0"
	TEST_NAME("1")
	UNPACKEDBCD_SKIP_LEADING_0S(bcd7)
    mv a1, a0
	UNPACKEDBCD_TO_STRING(buffer_str) 
	ASSERT_STR_EQUAL(buffer_str, "0")

	#-- unpackedBCD_skip_leading_0s([0,0,0,0]) = "0"
	TEST_NAME("2")
	UNPACKEDBCD_SKIP_LEADING_0S(bcd8)
    mv a1, a0
	UNPACKEDBCD_TO_STRING(buffer_str) 
	ASSERT_STR_EQUAL(buffer_str, "0")

    #----- Casos normales
	#-- unpackedBCD_skip_leading_0s([8]) = "8"
	TEST_NAME("3")
	UNPACKEDBCD_SKIP_LEADING_0S(bcd9)
    mv a1, a0
	UNPACKEDBCD_TO_STRING(buffer_str) 
	ASSERT_STR_EQUAL(buffer_str, "8")

	#-- unpackedBCD_skip_leading_0s([0, 8]) = "8"
	TEST_NAME("4")
	UNPACKEDBCD_SKIP_LEADING_0S(bcd10)
    mv a1, a0
	UNPACKEDBCD_TO_STRING(buffer_str) 
	ASSERT_STR_EQUAL(buffer_str, "8")

	#-- unpackedBCD_skip_leading_0s([0,0,0,0,8]) = "8"
	TEST_NAME("5")
	UNPACKEDBCD_SKIP_LEADING_0S(bcd11)
    mv a1, a0
	UNPACKEDBCD_TO_STRING(buffer_str) 
	ASSERT_STR_EQUAL(buffer_str, "8")

	#-- unpackedBCD_skip_leading_0s([0,0,0,0xC, 0xA, 0xF, 0xE]) = "CAFE"
	TEST_NAME("6")
	UNPACKEDBCD_SKIP_LEADING_0S(bcd12)
    mv a1, a0
	UNPACKEDBCD_TO_STRING(buffer_str) 
	ASSERT_STR_EQUAL(buffer_str, "CAFE")


	CHECK_SP_END(0x38)
	CHECK_STATICS_REGS_END
	STACK64_POP_ALL_STATICS
	UNSTACK64
#-----------------------------

#-----------------------------
unittest_u32_to_unpackedBCD:
	.text

	STACK64
    STACK64_PUSH_ALL_STATICS
	CHECK_STATICS_REGS_BEGIN
	CHECK_SP_BEGIN(0x38)

	TEST_TITTLE_BIG("unittest_u32_to_unpackedBCD()")

    #-- u32_to_unpackedBCD(buffer_bcd, size, num, base)

    #------------------ Pruebas con el 0 -----------------------------
	#-- u32_to_unpackedBCD(buff, 1, 0, DECIMAL) = "0"
	TEST_NAME("1")
	U32_TO_UNPACKEDBCD(buffer_bcd, 4, 0, DECIMAL)
	UNPACKEDBCD_TO_STRING(buffer_str, buffer_bcd) 
	ASSERT_STR_EQUAL(buffer_str, "0000")

	#-- u32_to_unpackedBCD(buff, 4, 0, DECIMAL) = "0000"
	TEST_NAME("2")
	U32_TO_UNPACKEDBCD(buffer_bcd, 4, 0, DECIMAL)
	UNPACKEDBCD_TO_STRING(buffer_str, buffer_bcd) 
	ASSERT_STR_EQUAL(buffer_str, "0000")

	#-- u32_to_unpackedBCD(buff, 8, 0, DECIMAL) = "00000000"
	TEST_NAME("3")
	U32_TO_UNPACKEDBCD(buffer_bcd, 8, 0, DECIMAL)
	UNPACKEDBCD_TO_STRING(buffer_str, buffer_bcd) 
	ASSERT_STR_EQUAL(buffer_str, "00000000")

	#-- u32_to_unpackedBCD(buff, 16, 0, DECIMAL) = "0000000000000000"
	TEST_NAME("4")
	U32_TO_UNPACKEDBCD(buffer_bcd, 16, 0, DECIMAL)
	UNPACKEDBCD_TO_STRING(buffer_str, buffer_bcd) 
	ASSERT_STR_EQUAL(buffer_str, "0000000000000000")

	#-- u32_to_unpackedBCD(buff, 32, 0, DECIMAL) = 
	#--     "00000000000000000000000000000000"
	TEST_NAME("5")
	U32_TO_UNPACKEDBCD(buffer_bcd, 32, 0, DECIMAL)
	UNPACKEDBCD_TO_STRING(buffer_str, buffer_bcd) 
	ASSERT_STR_EQUAL(buffer_str, "00000000000000000000000000000000")

	#----------------- Pruebas en base decimal -----------------------
	#-- u32_to_unpackedBCD(buff, 1, 5, DECIMAL) = "5"
	TEST_NAME("6")
	U32_TO_UNPACKEDBCD(buffer_bcd, 1, 5, DECIMAL)
	UNPACKEDBCD_TO_STRING(buffer_str, buffer_bcd) 
	ASSERT_STR_EQUAL(buffer_str, "5")

	#-- u32_to_unpackedBCD(buff, 2, 98, DECIMAL) = "98"
	TEST_NAME("7")
	U32_TO_UNPACKEDBCD(buffer_bcd, 2, 98, DECIMAL)
	UNPACKEDBCD_TO_STRING(buffer_str, buffer_bcd) 
	ASSERT_STR_EQUAL(buffer_str, "98")

	#-- u32_to_unpackedBCD(buff, 3, 100, DECIMAL) = "100"
	TEST_NAME("8")
	U32_TO_UNPACKEDBCD(buffer_bcd, 3, 100, DECIMAL)
	UNPACKEDBCD_TO_STRING(buffer_str, buffer_bcd) 
	ASSERT_STR_EQUAL(buffer_str, "100")

	#-- u32_to_unpackedBCD(buff, 4, 2026, DECIMAL) = "2026"
	TEST_NAME("9")
	U32_TO_UNPACKEDBCD(buffer_bcd, 4, 2026, DECIMAL)
	UNPACKEDBCD_TO_STRING(buffer_str, buffer_bcd) 
	ASSERT_STR_EQUAL(buffer_str, "2026")

	#-- u32_to_unpackedBCD(buff, 10, 123456789, DECIMAL) = "0123456789"
	TEST_NAME("10")
	U32_TO_UNPACKEDBCD(buffer_bcd, 10, 123456789, DECIMAL)
	UNPACKEDBCD_TO_STRING(buffer_str, buffer_bcd) 
	ASSERT_STR_EQUAL(buffer_str, "0123456789")

	#-- u32_to_unpackedBCD(buff, 14, 123456789, DECIMAL) = "00000123456789"
	TEST_NAME("11")
	U32_TO_UNPACKEDBCD(buffer_bcd, 14, 123456789, DECIMAL)
	UNPACKEDBCD_TO_STRING(buffer_str, buffer_bcd) 
	ASSERT_STR_EQUAL(buffer_str, "00000123456789")

	#----------------- Pruebas en base binaria -----------------------
	#-- u32_to_unpackedBCD(buff, 8, 0xAA, BINARIO) = "10101010"
	TEST_NAME("12")
	U32_TO_UNPACKEDBCD(buffer_bcd, 8, 0xAA, BINARIO)
	UNPACKEDBCD_TO_STRING(buffer_str, buffer_bcd) 
	ASSERT_STR_EQUAL(buffer_str, "10101010")

	#-- u32_to_unpackedBCD(buff, 8, 0xFF, BINARIO) = "11111111"
	TEST_NAME("13")
	U32_TO_UNPACKEDBCD(buffer_bcd, 8, 0xFF, BINARIO)
	UNPACKEDBCD_TO_STRING(buffer_str, buffer_bcd) 
	ASSERT_STR_EQUAL(buffer_str, "11111111")

	#-- u32_to_unpackedBCD(buff, 16, 0xF0F0, BINARIO) = "1111000011110000"
	TEST_NAME("14")
	U32_TO_UNPACKEDBCD(buffer_bcd, 16, 0xF0F0, BINARIO)
	UNPACKEDBCD_TO_STRING(buffer_str, buffer_bcd) 
	ASSERT_STR_EQUAL(buffer_str, "1111000011110000")

	#-- u32_to_unpackedBCD(buff, 32, 0xAAFFF0F0, BINARIO) =
	#--        "1010111111111111000011110000"
	TEST_NAME("15")
	U32_TO_UNPACKEDBCD(buffer_bcd, 32, 0xAAFFF0F0, BINARIO)
	UNPACKEDBCD_TO_STRING(buffer_str, buffer_bcd) 
	ASSERT_STR_EQUAL(buffer_str, "10101010111111111111000011110000")

	#-- u32_to_unpackedBCD(buff, 32, 0x1, BINARIO) =
	#--        "00000000000000000000000000000001"
	TEST_NAME("16")
	U32_TO_UNPACKEDBCD(buffer_bcd, 32, 0x00000001, BINARIO)
	UNPACKEDBCD_TO_STRING(buffer_str, buffer_bcd) 
	ASSERT_STR_EQUAL(buffer_str, "00000000000000000000000000000001")

	#----------------- Pruebas en base octal -----------------------
	#-- u32_to_unpackedBCD(buff, 3, 0o777, OCTAL) = "777"
	TEST_NAME("17")
	U32_TO_UNPACKEDBCD(buffer_bcd, 3, 511, OCTAL)
	UNPACKEDBCD_TO_STRING(buffer_str, buffer_bcd) 
	ASSERT_STR_EQUAL(buffer_str, "777")

	#-- u32_to_unpackedBCD(buff, 6, 0o234567, OCTAL) = "234567"
	TEST_NAME("18")
	U32_TO_UNPACKEDBCD(buffer_bcd, 6, 80247, OCTAL)
	UNPACKEDBCD_TO_STRING(buffer_str, buffer_bcd) 
	ASSERT_STR_EQUAL(buffer_str, "234567")

	#----------------- Pruebas en base hexadecimal -----------------------
	#-- u32_to_unpackedBCD(buff, 2, 0xAA, HEXADECIMAL) = "AA"
	TEST_NAME("19")
	U32_TO_UNPACKEDBCD(buffer_bcd, 2, 0xAA, HEXADECIMAL)
	UNPACKEDBCD_TO_STRING(buffer_str, buffer_bcd) 
	ASSERT_STR_EQUAL(buffer_str, "AA")

	#-- u32_to_unpackedBCD(buff, 2, 0x0F, HEXADECIMAL) = "0F"
	TEST_NAME("20")
	U32_TO_UNPACKEDBCD(buffer_bcd, 2, 0x0F, HEXADECIMAL)
	UNPACKEDBCD_TO_STRING(buffer_str, buffer_bcd) 
	ASSERT_STR_EQUAL(buffer_str, "0F")

	#-- u32_to_unpackedBCD(buff, 4, 0xCAFE, HEXADECIMAL) = "CAFE"
	TEST_NAME("21")
	U32_TO_UNPACKEDBCD(buffer_bcd, 4, 0xCAFE, HEXADECIMAL)
	UNPACKEDBCD_TO_STRING(buffer_str, buffer_bcd) 
	ASSERT_STR_EQUAL(buffer_str, "CAFE")

	#-- u32_to_unpackedBCD(buff, 8, 0xCAFEBACA, HEXADECIMAL) = "CAFEBACA"
	TEST_NAME("22")
	U32_TO_UNPACKEDBCD(buffer_bcd, 8, 0xCAFEBACA, HEXADECIMAL)
	UNPACKEDBCD_TO_STRING(buffer_str, buffer_bcd) 
	ASSERT_STR_EQUAL(buffer_str, "CAFEBACA")

	#-- u32_to_unpackedBCD(buff, 16, 0xBEBECAFE, HEXADECIMAL) = 
	#--         "00000000BEBECAFE"
	TEST_NAME("23")
	U32_TO_UNPACKEDBCD(buffer_bcd, 16, 0xBEBECAFE, HEXADECIMAL)
	UNPACKEDBCD_TO_STRING(buffer_str, buffer_bcd) 
	ASSERT_STR_EQUAL(buffer_str, "00000000BEBECAFE")

	#-- u32_to_unpackedBCD(buff, 32, 0xABCDEF01, HEXADECIMAL) = 
	#--         "000000000000000000000000ABCDEF01"
	TEST_NAME("24")
	U32_TO_UNPACKEDBCD(buffer_bcd, 32, 0xABCDEF01, HEXADECIMAL)
	UNPACKEDBCD_TO_STRING(buffer_str, buffer_bcd) 
	ASSERT_STR_EQUAL(buffer_str, "000000000000000000000000ABCDEF01")

	#----------------- Pruebas de truncado -----------------------
	#-- u32_to_unpackedBCD(buff, 2, 0xCAFE, HEXADECIMAL) = "FE"
	TEST_NAME("25")
	U32_TO_UNPACKEDBCD(buffer_bcd, 2, 0xCAFE, HEXADECIMAL)
	UNPACKEDBCD_TO_STRING(buffer_str, buffer_bcd) 
	ASSERT_STR_EQUAL(buffer_str, "FE")

	#-- u32_to_unpackedBCD(buff, 4, 0xCAFEBACA, HEXADECIMAL) = "BACA"
	TEST_NAME("26")
	U32_TO_UNPACKEDBCD(buffer_bcd, 4, 0xCAFEBACA, HEXADECIMAL)
	UNPACKEDBCD_TO_STRING(buffer_str, buffer_bcd) 
	ASSERT_STR_EQUAL(buffer_str, "BACA")


	CHECK_SP_END(0x38)
	CHECK_STATICS_REGS_END
	STACK64_POP_ALL_STATICS
	UNSTACK64
#-----------------------------

#-----------------------------
unittest_BCD_get_digit_size:
	.text

	STACK64
    STACK64_PUSH_ALL_STATICS
	CHECK_STATICS_REGS_BEGIN
	CHECK_SP_BEGIN(0x38)

	TEST_TITTLE_BIG("unittest_BCD_get_digit_size()")

    #-- BCD_get_digit_size(base)

    #--- Casos no posibles. En ese caso se asume sistema binario
	#-- BCD_get_digit_size(0) = 1
	TEST_NAME("1")
	BCD_GET_DIGIT_SIZE(0)
	ASSERT_EQUAL(a0, 1)

	#-- BCD_get_digit_size(1) = 1
	TEST_NAME("2")
	BCD_GET_DIGIT_SIZE(1)
	ASSERT_EQUAL(a0, 1)

    #---- Casos normales
	#-- BCD_get_digit_size(2) = 1
	TEST_NAME("3")
	BCD_GET_DIGIT_SIZE(2)
	ASSERT_EQUAL(a0, 1)

	#-- BCD_get_digit_size(3) = 2
	TEST_NAME("4")
	BCD_GET_DIGIT_SIZE(3)
	ASSERT_EQUAL(a0, 2)

	#-- BCD_get_digit_size(4) = 2
	TEST_NAME("5")
	BCD_GET_DIGIT_SIZE(4)
	ASSERT_EQUAL(a0, 2)

	#-- BCD_get_digit_size(5) = 3
	TEST_NAME("6")
	BCD_GET_DIGIT_SIZE(5)
	ASSERT_EQUAL(a0, 3)

	#-- BCD_get_digit_size(6) = 3
	TEST_NAME("7")
	BCD_GET_DIGIT_SIZE(6)
	ASSERT_EQUAL(a0, 3)

	#-- BCD_get_digit_size(7) = 3
	TEST_NAME("8")
	BCD_GET_DIGIT_SIZE(7)
	ASSERT_EQUAL(a0, 3)

	#-- BCD_get_digit_size(8) = 3
	TEST_NAME("9")
	BCD_GET_DIGIT_SIZE(8)
	ASSERT_EQUAL(a0, 3)

	#-- BCD_get_digit_size(9) = 4
	TEST_NAME("10")
	BCD_GET_DIGIT_SIZE(9)
	ASSERT_EQUAL(a0, 4)

	#-- BCD_get_digit_size(10) = 4
	TEST_NAME("11")
	BCD_GET_DIGIT_SIZE(10)
	ASSERT_EQUAL(a0, 4)

	#-- BCD_get_digit_size(11) = 4
	TEST_NAME("12")
	BCD_GET_DIGIT_SIZE(11)
	ASSERT_EQUAL(a0, 4)

	#-- BCD_get_digit_size(12) = 4
	TEST_NAME("13")
	BCD_GET_DIGIT_SIZE(12)
	ASSERT_EQUAL(a0, 4)

	#-- BCD_get_digit_size(13) = 4
	TEST_NAME("14")
	BCD_GET_DIGIT_SIZE(13)
	ASSERT_EQUAL(a0, 4)

	#-- BCD_get_digit_size(14) = 4
	TEST_NAME("15")
	BCD_GET_DIGIT_SIZE(14)
	ASSERT_EQUAL(a0, 4)

	#-- BCD_get_digit_size(15) = 4
	TEST_NAME("16")
	BCD_GET_DIGIT_SIZE(15)
	ASSERT_EQUAL(a0, 4)

	#-- BCD_get_digit_size(16) = 4
	TEST_NAME("17")
	BCD_GET_DIGIT_SIZE(16)
	ASSERT_EQUAL(a0, 4)

	#---- Comprobar valores altos. El resultado debe ser el mismo
	#---- que truncados a 5 bits
	#-- BCD_get_digit_size(0xFFFFFFFF) = 4
	TEST_NAME("18")
	BCD_GET_DIGIT_SIZE(0xFFFFFFFF)
	ASSERT_EQUAL(a0, 4)

	CHECK_SP_END(0x38)
	CHECK_STATICS_REGS_END
	STACK64_POP_ALL_STATICS
	UNSTACK64
#-----------------------------

#-----------------------------
unittest_BCD_get_max_digits:
	.text

	STACK64
    STACK64_PUSH_ALL_STATICS
	CHECK_STATICS_REGS_BEGIN
	CHECK_SP_BEGIN(0x38)

	TEST_TITTLE_BIG("unittest_BCD_get_max_digits()")

    #-- BCD_get_max_digits(base)

    #--- Casos no posibles. En ese caso se asume el numero maximo 
	#--- de digitos (sistema binario)

	#-- BCD_get_max_digits(0) = 32
	TEST_NAME("1")
	BCD_GET_MAX_DIGITS(0)
	ASSERT_EQUAL(a0, 32)

	#-- BCD_get_max_digits(1) = 32
	TEST_NAME("2")
	BCD_GET_MAX_DIGITS(1)
	ASSERT_EQUAL(a0, 32)

	#-------- Casos normales
	#-- BCD_get_max_digits(2) = 32
	TEST_NAME("3")
	BCD_GET_MAX_DIGITS(2)
	ASSERT_EQUAL(a0, 32)

	#-- BCD_get_max_digits(3) = 21
	TEST_NAME("4")
	BCD_GET_MAX_DIGITS(3)
	ASSERT_EQUAL(a0, 21)

	#-- BCD_get_max_digits(4) = 16
	TEST_NAME("5")
	BCD_GET_MAX_DIGITS(4)
	ASSERT_EQUAL(a0, 16)

	#-- BCD_get_max_digits(5) = 14
	TEST_NAME("6")
	BCD_GET_MAX_DIGITS(5)
	ASSERT_EQUAL(a0, 14)

	#-- BCD_get_max_digits(6) = 13
	TEST_NAME("7")
	BCD_GET_MAX_DIGITS(6)
	ASSERT_EQUAL(a0, 13)

	#-- BCD_get_max_digits(7) = 12
	TEST_NAME("8")
	BCD_GET_MAX_DIGITS(7)
	ASSERT_EQUAL(a0, 12)

	#-- BCD_get_max_digits(8) = 11
	TEST_NAME("9")
	BCD_GET_MAX_DIGITS(8)
	ASSERT_EQUAL(a0, 11)

	#-- BCD_get_max_digits(9) = 11
	TEST_NAME("10")
	BCD_GET_MAX_DIGITS(9)
	ASSERT_EQUAL(a0, 11)

	#-- BCD_get_max_digits(10) = 10
	TEST_NAME("11")
	BCD_GET_MAX_DIGITS(10)
	ASSERT_EQUAL(a0, 10)

	#-- BCD_get_max_digits(11) = 10
	TEST_NAME("12")
	BCD_GET_MAX_DIGITS(11)
	ASSERT_EQUAL(a0, 10)

	#-- BCD_get_max_digits(12) = 9
	TEST_NAME("13")
	BCD_GET_MAX_DIGITS(12)
	ASSERT_EQUAL(a0, 9)

	#-- BCD_get_max_digits(13) = 9
	TEST_NAME("14")
	BCD_GET_MAX_DIGITS(13)
	ASSERT_EQUAL(a0, 9)

	#-- BCD_get_max_digits(14) = 9
	TEST_NAME("15")
	BCD_GET_MAX_DIGITS(14)
	ASSERT_EQUAL(a0, 9)

	#-- BCD_get_max_digits(15) = 9
	TEST_NAME("16")
	BCD_GET_MAX_DIGITS(15)
	ASSERT_EQUAL(a0, 9)

	#-- BCD_get_max_digits(16) = 8
	TEST_NAME("17")
	BCD_GET_MAX_DIGITS(16)
	ASSERT_EQUAL(a0, 8)

	CHECK_SP_END(0x38)
	CHECK_STATICS_REGS_END
	STACK64_POP_ALL_STATICS
	UNSTACK64
#-----------------------------





#------ PRUEBAS DE FUNCIONES ANTIGUAS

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
