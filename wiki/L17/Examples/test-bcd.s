#------------------------------------------------
#-- Pruebas unitarias de la biblioteca STDIO
#------------------------------------------------

    .include "so.h"
    .include "stack.h"
    .include "bcd.h"
    .include "unittest.h"


	#-- Longitud maxima del buffer de pruebas
	.eqv MAX 256

	.data
	#-- Buffer de prueba para imprimir
buffer_str: .space MAX

    .text

    #-------------------------
    #-- TESTS UNITARIOS
    #-------------------------
    jal unittest_BCD_to_ascii
	#jal unittest_unpackedBCD_to_string
	#jal unittest_unpackedBCD_skip_leading_0s


    #-- Terminar
    EXIT

#-----------------------------
unittest_BCD_to_ascii:
	STACK16

	TEST_TITTLE("----- BCD_to_ASCII()--------\n")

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

	UNSTACK16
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

	STACK16

	TEST_TITTLE("----- unpackedBCD_to_string()--------\n")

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
	

	UNSTACK16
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

	STACK16

	TEST_TITTLE("----- unpackedBCD_skip_leading_0s()--------\n")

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


	UNSTACK16
#-----------------------------
