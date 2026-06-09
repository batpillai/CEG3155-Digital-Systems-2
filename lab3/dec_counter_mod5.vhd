LIBRARY ieee;
USE ieee.STD_LOGIC_1164.all;
USE work.CEG3155_essentials_pkg.all;

ENTITY dec_counter_mod5 IS
  PORT(
    i_resetBar        : in STD_LOGIC;
    i_clk             : in STD_LOGIC;
    i_dec             : in STD_LOGIC;
    i_setCounter      : in STD_LOGIC;
    o_done            : out STD_LOGIC;
    o_q               : out STD_LOGIC_VECTOR(2 downto 0)
  );
END dec_counter_mod5;

ARCHITECTURE rtl OF dec_counter_mod5 IS
  SIGNAL int_iY         : STD_LOGIC_VECTOR(2 downto 0);
  SIGNAL int_oy         : STD_LOGIC_VECTOR(2 downto 0);
  SIGNAL int_en         : STD_LOGIC;
BEGIN
  gen_dFF : FOR i IN 0 TO 2 GENERATE
  BEGIN
    dFFar_bit : dFFas_EN
      PORT MAP(
        i_d => int_iY(i),
        i_setBar => i_resetBar,
        i_clk => i_clk,
        i_en => int_en,
        o_q => int_oy(i),
        o_qBar => OPEN
      );
  END GENERATE gen_dFF;
  
  
  -- Concurrent Signals
  int_iY(2) <= (not int_oy(1) and not int_oy(0)) or (int_oy(2) and int_oy(0));
  int_iY(1) <= not int_oy(0) or int_oy(2);
  int_iY(0) <= (not int_oy(1) and not int_oy(0)) or (not int_oy(2) and int_oy(1));
  int_en    <= i_dec or i_setCounter;
  
  -- Output Drivers
  o_q <= int_oy;
  o_done <= not (int_oy(2) or int_oy(1) or int_oy(0));
END rtl;
