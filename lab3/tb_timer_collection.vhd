LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY tb_timer_collection IS
END tb_timer_collection;

ARCHITECTURE behavior OF tb_timer_collection IS

  --------------------------------------------------------------------
  -- Component Declaration for the Unit Under Test (UUT)
  --------------------------------------------------------------------
  COMPONENT timer_collection
    PORT(
      i_state            : IN  STD_LOGIC_VECTOR(2 downto 0);
      i_mainStreet_timer : IN  STD_LOGIC_VECTOR(3 downto 0);
      i_sideStreet_timer : IN  STD_LOGIC_VECTOR(3 downto 0);
      i_resetBar         : IN  STD_LOGIC;
      i_clk              : IN  STD_LOGIC;
      o_done             : OUT STD_LOGIC;
      o_currentTimer     : OUT STD_LOGIC_VECTOR(3 downto 0)
    );
  END COMPONENT;

  --------------------------------------------------------------------
  -- Signals for connecting to DUT
  --------------------------------------------------------------------
  SIGNAL i_state            : STD_LOGIC_VECTOR(2 downto 0) := (2 => '1', others => '0');
  SIGNAL i_mainStreet_timer : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
  SIGNAL i_sideStreet_timer : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
  SIGNAL i_resetBar         : STD_LOGIC := '0';
  SIGNAL i_clk              : STD_LOGIC := '0';
  SIGNAL o_done             : STD_LOGIC;
  SIGNAL o_currentTimer     : STD_LOGIC_VECTOR(3 downto 0);

  CONSTANT clk_period : TIME := 10 ns;

BEGIN

  --------------------------------------------------------------------
  -- Instantiate the Unit Under Test (UUT)
  --------------------------------------------------------------------
  uut : timer_collection
    PORT MAP (
      i_state            => i_state,
      i_mainStreet_timer => i_mainStreet_timer,
      i_sideStreet_timer => i_sideStreet_timer,
      i_resetBar         => i_resetBar,
      i_clk              => i_clk,
      o_done             => o_done,
      o_currentTimer     => o_currentTimer
    );

  --------------------------------------------------------------------
  -- Clock process
  --------------------------------------------------------------------
  clk_process : PROCESS
  BEGIN
    i_clk <= '0';
    WAIT FOR clk_period / 2;
    i_clk <= '1';
    WAIT FOR clk_period / 2;
  END PROCESS;

  --------------------------------------------------------------------
  -- Stimulus process
  --------------------------------------------------------------------
  stim_proc : PROCESS
  BEGIN
    ----------------------------------------------------------------
    -- Reset and initialization (State Start)
    ----------------------------------------- -----------------------
    i_resetBar <= '0';
    i_state <= "100"; -- State START
    i_mainStreet_timer <= "1010";  -- 10 decimal
    i_sideStreet_timer <= "0101";  -- 5 decimal
    WAIT FOR clk_period;
    i_resetBar <= '1';
    WAIT FOR clk_period/2;

    ----------------------------------------------------------------
    -- STATE A (000): MainStreetCounter (10 clock cycles)
    ----------------------------------------------------------------
    i_state <= "000";
    REPORT "Entering STATE A (000): MainStreetCounter (10 cycles)";
    WAIT FOR 11 * clk_period;

    ----------------------------------------------------------------
    -- STATE B (001): MainStreetYellowCounter (7 clock cycles)
    ----------------------------------------------------------------
    i_state <= "001";
    REPORT "Entering STATE B (001): MainStreetYellowCounter (7 cycles)";
    WAIT FOR 8 * clk_period;

    ----------------------------------------------------------------
    -- STATE C (011): SideStreetCounter (5 clock cycles)
    ----------------------------------------------------------------
    i_state <= "011";
    REPORT "Entering STATE C (011): SideStreetCounter (5 cycles)";
    WAIT FOR 6 * clk_period;

    ----------------------------------------------------------------
    -- STATE D (010): SideStreetYellowCounter (7 clock cycles)
    ----------------------------------------------------------------
    i_state <= "010";
    REPORT "Entering STATE D (010): SideStreetYellowCounter (7 cycles)";
    WAIT FOR 8 * clk_period;

    ----------------------------------------------------------------
    -- End of simulation
    ----------------------------------------------------------------
    REPORT "Simulation complete.";
    WAIT;
  END PROCESS;

END behavior;
