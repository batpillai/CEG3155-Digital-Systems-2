LIBRARY ieee;
USE ieee.STD_LOGIC_1164.ALL;

ENTITY mux21 IS
  PORT(
    i_A       : IN STD_LOGIC;
    i_B       : IN STD_LOGIC;
    i_s       : IN STD_LOGIC;
    o         : OUT STD_LOGIC
  );
END mux21;

ARCHITECTURE rtl OF mux21 IS
  SIGNAL int_o        : STD_LOGIC;
BEGIN
  -- Concurrent Signal
  int_o <= (not i_s and i_A) or (i_s and i_B);
  
  -- Output Driver
  o <= int_o;
END rtl;
