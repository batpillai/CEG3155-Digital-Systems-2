LIBRARY ieee;
USE ieee.STD_LOGIC_1164.ALL;
USE work.CEG3155_essentials_pkg.ALL;

ENTITY fsm_controller IS
  PORT(
    i_resetBar            : IN STD_LOGIC;
    i_clk                 : IN STD_LOGIC;
    i_timerDone           : IN STD_LOGIC;
    i_sscs                : IN STD_LOGIC;
    o_MST                 : OUT STD_LOGIC_VECTOR(2 downto 0);
    o_SST                 : OUT STD_LOGIC_VECTOR(2 downto 0);
    o_state               : OUT STD_LOGIC_VECTOR(2 downto 0)
  );
END fsm_controller;

ARCHITECTURE rtl OF fsm_controller IS
  SIGNAL int_oy               : STD_LOGIC_VECTOR(2 downto 0); -- Next state
  SIGNAL int_iY               : STD_LOGIC_VECTOR(2 downto 0); -- Current state
BEGIN
  -- Generate 2 LSB
  gen_dFF : FOR i IN 0 TO 1 GENERATE
    dFF_state : dFFar_EN
      PORT MAP(
        i_d        => int_iY(i),
        i_resetBar => i_resetBar,
        i_clk      => i_clk,
        i_en       => '1',
        o_q        => int_oy(i),
        o_qBar     => OPEN
      );
  END GENERATE gen_dFF;
  
  -- Generate MSB
  dFF_start : dFFas_EN
    PORT MAP(
      i_d        => int_iY(2),
      i_setBar   => i_resetBar,
      i_clk      => i_clk,
      i_en       => '1',
      o_q        => int_oy(2),
      o_qBar     => OPEN
    );
  
  -- Concurrent Signals
  int_iY(2)      <= '0';
  int_iY(1)      <= (int_oy(0) and i_timerDone) or (int_oy(1) and (not i_timerDone));
  int_iY(0)      <= ((not int_oy(1)) and int_oy(0)) or (int_oy(0) and (not i_timerDone)) or ((not int_oy(2)) and (not int_oy(1)) and i_sscs and i_timerDone); 
  
  -- Output Drivers
  o_MST         <= (not (int_oy(1) or int_oy(0))) & ((not int_oy(1)) and int_oy(0)) & (int_oy(1));
  o_SST         <= (int_oy(1) and int_oy(0)) & (int_oy(1) and (not int_oy(0))) & (not int_oy(1));
  o_state       <= int_oy;
END rtl;
  
