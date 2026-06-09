LIBRARY ieee;
USE ieee.STD_LOGIC_1164.ALL;
USE work.CEG3155_essentials_pkg.ALL;

ENTITY tb_loadable_counter IS
END tb_loadable_counter;

ARCHITECTURE testbench OF tb_loadable_counter IS
  SIGNAL i_loadable   : STD_LOGIC_VECTOR(3 DOWNTO 0) := "0111";  -- start with 7
  SIGNAL i_setCounter : STD_LOGIC := '1';
  SIGNAL i_resetBar   : STD_LOGIC := '0';
  SIGNAL i_clk        : STD_LOGIC := '0';
  SIGNAL o_done       : STD_LOGIC;
  SIGNAL o_q          : STD_LOGIC_VECTOR(3 DOWNTO 0);

  CONSTANT clk_period : TIME := 10 ns;
BEGIN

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
  -- DUT instantiation
  --------------------------------------------------------------------
  uut : ENTITY work.loadable_counter(rtl)
    PORT MAP (
      i_loadable   => i_loadable,
      i_setCounter => i_setCounter,
      i_resetBar   => i_resetBar,
      i_clk        => i_clk,
      o_done       => o_done,
      o_q          => o_q
    );

  --------------------------------------------------------------------
  -- Stimulus process
  --------------------------------------------------------------------
  stim_proc : PROCESS
  BEGIN
    ----------------------------------------------------------------
    -- Reset phase
    ----------------------------------------------------------------
    i_resetBar <= '0';
    WAIT FOR clk_period;
    i_resetBar <= '1';

    ----------------------------------------------------------------
    -- FIRST TEST: load "0111" (7)
    ----------------------------------------------------------------
    i_loadable   <= "1111";
    i_setCounter <= '1';               -- load value
    WAIT FOR clk_period;
    i_setCounter <= '0';               -- start decrementing
    REPORT "Loaded value 0111 (7). Counting down...";
    WAIT FOR 15 * clk_period;           -- let it count

    ----------------------------------------------------------------
    -- SECOND TEST: load "0101" (5)
    ----------------------------------------------------------------
    i_setCounter <= '1';               -- enable load
    i_loadable   <= "0101";            -- new value
    WAIT FOR clk_period;
    i_setCounter <= '0';               -- start decrementing
    REPORT "Loaded value 0101 (5). Counting down...";
    WAIT FOR 5 * clk_period;
    i_setCounter <= '1';

    ----------------------------------------------------------------
    -- End of simulation
    ----------------------------------------------------------------
    REPORT "Simulation finished. Final o_done = " & STD_LOGIC'image(o_done) SEVERITY NOTE;
    WAIT;
  END PROCESS;

END testbench;
