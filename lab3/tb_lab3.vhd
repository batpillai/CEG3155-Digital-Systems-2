LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY tb_lab3 IS
END tb_lab3;

ARCHITECTURE behavior OF tb_lab3 IS

  -- DUT port signals
  SIGNAL i_resetBar         : STD_LOGIC := '0';
  SIGNAL i_clk              : STD_LOGIC := '0';
  SIGNAL i_sscs             : STD_LOGIC := '0';  -- Side Street Car Sensor
  SIGNAL i_mainStreet_timer : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
  SIGNAL i_sideStreet_timer : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
  SIGNAL o_MST              : STD_LOGIC_VECTOR(2 downto 0);
  SIGNAL o_SST              : STD_LOGIC_VECTOR(2 downto 0);
  SIGNAL o_currentTimer     : STD_LOGIC_VECTOR(3 downto 0);

  -- Clock period definition
  CONSTANT clk_period : TIME := 10 ns;

BEGIN

  --------------------------------------------------------------------
  -- Instantiate the Unit Under Test (UUT)
  --------------------------------------------------------------------
  uut : ENTITY work.lab3(rtl)
    PORT MAP (
      i_resetBar         => i_resetBar,
      i_clk              => i_clk,
      i_sscs             => i_sscs,
      i_mainStreet_timer => i_mainStreet_timer,
      i_sideStreet_timer => i_sideStreet_timer,
      o_MST              => o_MST,
      o_SST              => o_SST,
      o_currentTimer     => o_currentTimer
    );

  --------------------------------------------------------------------
  -- Clock generation
  --------------------------------------------------------------------
  clk_process : PROCESS
  BEGIN
    LOOP
      i_clk <= '0';
      WAIT FOR clk_period / 2;
      i_clk <= '1';
      WAIT FOR clk_period / 2;
    END LOOP;
  END PROCESS;

  --------------------------------------------------------------------
  -- Stimulus process
  --------------------------------------------------------------------
  stim_proc : PROCESS
  BEGIN
    ------------------------------------------------------------
    -- Reset phase
    ------------------------------------------------------------
    i_resetBar <= '0';
    i_sscs <= '0';                      -- no car at side street
    i_mainStreet_timer <= "1010";       -- 10 cycles for main street green
    i_sideStreet_timer <= "0101";       -- 5 cycles for side street green
    WAIT FOR 2 * clk_period;

    i_resetBar <= '1';
    i_sscs <= '1';
    REPORT "Reset deasserted, starting FSM";

    ------------------------------------------------------------
    -- Phase 1: Main Street Green (state A)
    ------------------------------------------------------------
    WAIT FOR 10 * clk_period;
    i_sscs <= '0'; 
    
    WAIT FOR 3 * clk_period;
    i_sscs <= '1';
    REPORT "Main Street Green complete";

    ------------------------------------------------------------
    -- Phase 2: Main Street Yellow (state B)
    ------------------------------------------------------------
    WAIT FOR 7 * clk_period;
    REPORT "Main Street Yellow complete";

    ------------------------------------------------------------
    -- Phase 3: Side Street Green (state C)
    ------------------------------------------------------------
    WAIT FOR 5 * clk_period;
    REPORT "Side Street Green complete";

    ------------------------------------------------------------
    -- Phase 4: Side Street Yellow (state D)
    ------------------------------------------------------------
    WAIT FOR 7 * clk_period;
    REPORT "Side Street Yellow complete";

    ------------------------------------------------------------
    -- Test: Car arrives at side street mid-cycle
    ------------------------------------------------------------
    REPORT "Car detected at side street";
    i_sscs <= '1';
    WAIT FOR 5 * clk_period;
    i_sscs <= '0';

    ------------------------------------------------------------
    -- Let FSM run a few more cycles to observe transitions
    ------------------------------------------------------------
    WAIT FOR 20 * clk_period;
    REPORT "Simulation complete." SEVERITY NOTE;

    WAIT;
  END PROCESS;

END behavior;
