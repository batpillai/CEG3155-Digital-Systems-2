--0000 | 0000
--0001 | 0000
--0010 | 0001
--0011 | 0010
--0100 | 0011
--0101 | 0100
--0110 | 0101
--0111 | 0110
--1000 | 0111
--1001 | 1000
--1010 | 1001
--1011 | 1010
--1100 | 1011
--1101 | 1100
--1110 | 1101
--1111 | 1110

LIBRARY ieee;
USE ieee.STD_LOGIC_1164.ALL;
USE work.CEG3155_essentials_pkg.ALL;

ENTITY loadable_counter IS
  PORT(
    i_loadable          : IN STD_LOGIC_VECTOR(3 downto 0);
    i_setCounter        : IN STD_LOGIC;
    i_resetBar          : IN STD_LOGIC;
    i_clk               : IN STD_LOGIC;
    o_done              : OUT STD_LOGIC;
    o_q                 : OUT STD_LOGIC_VECTOR(3 downto 0)
  );
END loadable_counter;

ARCHITECTURE rtl OF loadable_counter IS
  SIGNAL int_iY, int_oY         : STD_LOGIC_VECTOR(3 downto 0);
  SIGNAL int_oMux               : STD_LOGIC_VECTOR(3 downto 0);
  SIGNAL int_load               : STD_LOGIC;
BEGIN
  -- Load or decrement
  gen_mux21_4bits : FOR i IN 0 TO 3 GENERATE
  BEGIN
    mux21_bit : mux21
      PORT MAP(
        i_A   => int_iY(i),
        i_B   => i_loadable(i),
        i_s   => i_setCounter,
        o     => int_oMux(i)
      );  
  END GENERATE gen_mux21_4bits;
  
  -- Generate dFF per bit
  gen_dFF : FOR i IN 0 TO 3 GENERATE
  BEGIN
    dFF_bit : dFFar_EN
      PORT MAP(
        i_d        => int_oMux(i),
        i_resetBar => i_resetBar,
        i_clk      => i_clk,
        i_en       => '1',
        o_q        => int_oy(i),
        o_qBar     => OPEN
      );
  END GENERATE gen_dFF;
  
  -- Concurrent Signals
  int_iY(3) <= (int_oy(3) and int_oy(2)) or (int_oy(3) and int_oy(1)) or (int_oy(3) and int_oy(0));
  int_iY(2) <= (int_oy(2) and int_oy(1)) or (int_oy(2) and int_oy(0)) or (int_oy(3) and(not int_oy(2)) and (not int_oy(1)) and (not int_oy(0)));
  int_iY(1) <= (int_oy(3) and (not int_oy(1)) and (not int_oy(0))) or (int_oy(2) and (not int_oy(1)) and (not int_oy(0))) or (int_oy(1) and int_oy(0));
  int_iY(0) <= (int_oy(1) and (not int_oy(0))) or (int_oy(2) and (not int_oy(0))) or (int_oy(3) and (not int_oy(0)));
  
  -- Output Drivers
  o_done <= not (int_oy(3) or int_oy(2) or int_oy(1) or int_oy(0));
  o_q <= int_oy;
END rtl;
