LIBRARY ieee;
USE ieee.STD_LOGIC_1164.ALL;
USE work.CEG3155_essentials_pkg.ALL;

ENTITY tb_fsm_controller IS
END tb_fsm_controller;  
  
ARCHITECTURE testbench OF tb_fsm_controller IS
    SIGNAL i_resetBar            : STD_LOGIC := '1';
    SIGNAL i_clk                 : STD_LOGIC := '0';
    SIGNAL i_timerDone           : STD_LOGIC := '0';
    SIGNAL i_sscs                : STD_LOGIC := '0';
    SIGNAL o_MST                 : STD_LOGIC_VECTOR(2 downto 0);
    SIGNAL o_SST                 : STD_LOGIC_VECTOR(2 downto 0);
    SIGNAL o_state               : STD_LOGIC_VECTOR(2 downto 0);
BEGIN
  clk_proc : PROCESS
  BEGIN
    LOOP
      i_clk <= '0';
      WAIT FOR clk_period/2;
      i_clk <= '1';
      WAIT FOR clk_period/2;
    END LOOP;
  END PROCESS clk_proc;
  
  uut : ENTITY work.fsm_controller(rtl) 
    PORT MAP(
      i_resetBar    => i_resetBar,
      i_clk         => i_clk,
      i_timerDone   => i_timerDone,
      i_sscs        => i_sscs,
      o_MST         => o_MST,
      o_SST         => o_SST,
      o_state       => o_state
    );
  stim_proc : PROCESS
  BEGIN
    -- Reset
    i_resetBar <= '0';
    WAIT FOR clk_period;
    i_resetBar <= '1';
    
    -- Main Street Green Light
    WAIT FOR clk_period;
    
    i_sscs <= '1';
    WAIT FOR clk_period;
    i_sscs <= '0';
    
    WAIT FOR clk_period;
    
    i_timerDone <= '1';
    WAIT FOR clk_period;
    
    -- Main Street Turning Yellow
    i_sscs <= '1';
    WAIT FOR clk_period;
    i_timerDone <= '0';
    
    -- Main Street Yellow Light
    WAIT FOR 3*clk_period;
    
    -- Main Street Turning Red
    i_timerDone <= '1';
    WAIT FOR clk_period;
    i_timerDone <= '0';
    
    -- Main Street Red Light
    WAIT FOR 3*clk_period;
    
    -- Side Street Turning Yellow
    i_timerDone <= '1';
    i_sscs <= '0';
    WAIT FOR clk_period;
    i_timerDone <= '0';
    
    -- Side Street Red Light, Main Street Green Light
    WAIT FOR 3*clk_period;
    
    -- Main street Turning Yellow:
    i_timerDone <= '1';
    WAIT FOR 2*clk_period;
    
    -- Car detected, turn yellow
    i_sscs <= '1';
    WAIT FOR clk_period;
    i_timerDone <= '0';
    
    WAIT;
  END PROCESS stim_proc;
END testbench;