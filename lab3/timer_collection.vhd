LIBRARY ieee;
USE ieee.STD_LOGIC_1164.all;
USE work.CEG3155_essentials_pkg.all;

ENTITY timer_collection IS
	port(
	  i_state                   : in STD_LOGIC_VECTOR(2 downto 0);
	  i_mainStreet_timer        : in STD_LOGIC_VECTOR(3 downto 0);
	  i_sideStreet_timer        : in STD_LOGIC_VECTOR(3 downto 0);
	  i_resetBar                : in STD_LOGIC;
	  i_clk                     : in STD_LOGIC;
	  o_done                    : out STD_LOGIC;
	  o_currentTimer            : out STD_LOGIC_VECTOR(3 downto 0)
	);
END timer_collection;

ARCHITECTURE rtl OF timer_collection IS
  SIGNAL int_set_counter             : STD_LOGIC_VECTOR(3 downto 0);
  SIGNAL int_currentTime             : STD_LOGIC_VECTOR(3 downto 0);
  SIGNAL int_done_mux                : STD_LOGIC_VECTOR(3 downto 0);
  SIGNAL int_done                    : STD_LOGIC;
  SIGNAL int_mainStreet_timer        : STD_LOGIC_VECTOR(3 downto 0);
  SIGNAL int_mainStreetYellow_timer  : STD_LOGIC_VECTOR(3 downto 0);
  SIGNAL int_sideStreet_timer        : STD_LOGIC_VECTOR(3 downto 0);
  SIGNAL int_sideStreetYellow_timer  : STD_LOGIC_VECTOR(3 downto 0);
  
  SIGNAL int_hardcode1               : STD_LOGIC_VECTOR(3 downto 0) := "0111";
  SIGNAL int_hardcode2               : STD_LOGIC_VECTOR(3 downto 0) := "0111";
BEGIN
  counter_MainStreet : ENTITY work.loadable_counter(rtl)
    PORT MAP(
      i_loadable   => i_mainStreet_timer, -- load input
      i_setCounter => int_set_counter(0), -- Decided by decoder
      i_resetBar   => i_resetBar,
      i_clk        => i_clk,
      o_done       => int_done_mux(0),      -- Throw into mux41 
      o_q          => int_mainStreet_timer  -- Throw into mux41
    );
    
  counter_MainStreetYellow : ENTITY work.loadable_counter(rtl)
    PORT MAP(
      i_loadable   => int_hardcode1,      -- hard coded counter
      i_setCounter => int_set_counter(1), -- decided by counter
      i_resetBar   => i_resetBar,
      i_clk        => i_clk,
      o_done       => int_done_mux(1),    -- Throw into mux41
      o_q          => int_mainStreetYellow_timer --Throw into mux41
    );

  counter_SideStreet : ENTITY work.loadable_counter(rtl)
    PORT MAP(
      i_loadable   => i_sideStreet_timer,
      i_setCounter => int_set_counter(2),
      i_resetBar   => i_resetBar,
      i_clk        => i_clk,
      o_done       => int_done_mux(2),
      o_q          => int_sideStreet_timer
    );
  
  counter_SideStreetYellow : ENTITY work.loadable_counter(rtl)
    PORT MAP(
      i_loadable   => int_hardcode2,
      i_setCounter => int_set_counter(3),
      i_resetBar   => i_resetBar,
      i_clk        => i_clk,
      o_done       => int_done_mux(3),
      o_q          => int_sideStreetYellow_timer
    );
    
  mux41_done : mux41
    PORT MAP(
      i_A => int_done_mux(0), -- Counter 1 at state 00
      i_B => int_done_mux(1), -- Counter 2 at state 01
      i_C => int_done_mux(3), -- Counter 4 at state 10
      i_D => int_done_mux(2), -- Counter 3 at state 11
      i_s0 => i_state(0),
      i_s1 => i_state(1),
      o => int_done
    );
    
  gen_mux41 : FOR i IN 0 TO 3 GENERATE
    mux41_currentTimer : mux41
      PORT MAP(
        i_A => int_mainStreet_timer(i), -- Counter 1 at state --
        i_B => int_mainStreetYellow_timer(i), -- Counter 2 at state 01
        i_C => int_sideStreetYellow_timer(i), -- Counter 4 at state 10
        i_D => int_sideStreet_timer(i), -- Counter 3 at state 11
        i_s0 => i_state(0),
        i_s1 => i_state(1),
        o => int_currentTime(i)
      );
  END GENERATE gen_mux41;
  
  
  -- Implement decoder here-------------------------------------------
  decoder_state_timer : ENTITY work.decoder_state_timer(rtl)
    PORT MAP(
      i_state => i_state,
      o_setCounter => int_set_counter
  );  
  --------------------------------------------------------------------
  
  -- Output drivers
  o_done <= int_done;
  o_currentTimer <= int_currentTime;
END rtl;