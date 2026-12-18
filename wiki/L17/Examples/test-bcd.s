#------------------------------------------------
#-- Pruebas unitarias de la biblioteca STDIO
#------------------------------------------------

    .include "so.h"
    .include "stack.h"
    .include "bcd.h"
    .include "unittest.h"

    .text

    #-------------------------
    #-- TESTS UNITARIOS
    #-------------------------
    jal unittest_BCD_to_ascii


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
