LIBRARY ieee;
USE ieee.STD_LOGIC_1164.all;

ENTITY mux41 IS
  PORT(
    i_A       : IN STD_LOGIC;
    i_B       : IN STD_LOGIC;
    i_C       : IN STD_LOGIC;
    i_D       : IN STD_LOGIC;
    i_s0      : IN STD_LOGIC;
    i_s1      : IN STD_LOGIC;
    o         : OUT STD_LOGIC
  );
END mux41;

ARCHITECTURE rtl OF mux41 IS
  SIGNAL int_o      : STD_LOGIC;
BEGIN
  -- Concurrent Signal
  int_o <= (not i_s1 and not i_s0 and i_A) or (not i_s1 and i_s0 and i_B) or (i_s1 and not i_s0 and i_C) or (i_s1 and i_s0 and i_D);
  -- Output Driver
  o <= int_o;
END rtl;
  
   
