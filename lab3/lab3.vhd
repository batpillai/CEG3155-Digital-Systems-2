LIBRARY ieee;
USE ieee.STD_LOGIC_1164.ALL;

ENTITY lab3 IS
	PORT(
	  i_resetBar         : in STD_LOGIC;
	  i_clk              : in STD_LOGIC;
	  i_sscs             : in STD_LOGIC;
	  i_mainStreet_timer : in STD_LOGIC_VECTOR(3 downto 0);
	  i_sideStreet_timer : in STD_LOGIC_VECTOR(3 downto 0);
	  o_MST              : out STD_LOGIC_VECTOR(2 downto 0);
	  o_SST              : out STD_LOGIC_VECTOR(2 downto 0);
	  o_currentTimer     : out STD_LOGIC_VECTOR(3 downto 0)
	);
END lab3;

ARCHITECTURE rtl OF lab3 IS
  SIGNAL int_state  	       : STD_LOGIC_VECTOR(2 downto 0);
  SIGNAL int_timerDone      : STD_LOGIC;
  
BEGIN
  
  fsm_controller : ENTITY work.fsm_controller(rtl)
    PORT MAP(
      i_resetBar  => i_resetBar,
      i_clk       => i_clk,
      i_timerDone => int_timerDone,
      i_sscs      => i_sscs,
      o_MST       => o_MST,
      o_SST       => o_SST,
      o_state     => int_state
    );
    
  timer_collection : ENTITY work.timer_collection(rtl)
    PORT MAP(
      i_state   	        => int_state,
      i_mainStreet_timer => i_mainStreet_timer,
      i_sideStreet_timer => i_sideStreet_timer,
      i_resetBar         => i_resetBar,
      i_clk              => i_clk,
      o_done             => int_timerDone,
      o_currentTimer     => o_currentTimer
    );
      
END rtl;