#---------------------------------
#-- MACROS Y DEFINICIONES PARA
#-- LA BIBLIOTECA BCD
#---------------------------------

#------------------------ BCD_to_ASCII(dig) ------------
.macro BCD_TO_ASCII(%dig)
  li a0, %dig
  jal BCD_to_ascii
.end_macro
