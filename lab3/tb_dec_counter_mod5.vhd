LIBRARY ieee;
USE ieee.STD_LOGIC_1164.ALL;
USE ieee.STD_LOGIC_UNSIGNED.ALL;

ENTITY tb_dec_counter_mod5 IS
END tb_dec_counter_mod5;

ARCHITECTURE behavior OF tb_dec_counter_mod5 IS

  -- Component Declaration
  COMPONENT dec_counter_mod5
    PORT(
      i_resetBar : IN STD_LOGIC;
      i_clk      : IN STD_LOGIC;
      i_dec      : IN STD_LOGIC;
      o_done     : OUT STD_LOGIC;
      o_q        : OUT STD_LOGIC_VECTOR(2 DOWNTO 0)
    );
  END COMPONENT;

  -- Signals for DUT
  SIGNAL i_resetBar : STD_LOGIC := '0';
  SIGNAL i_clk      : STD_LOGIC := '0';
  SIGNAL i_dec      : STD_LOGIC := '0';
  SIGNAL o_done     : STD_LOGIC;
  SIGNAL o_q        : STD_LOGIC_VECTOR(2 DOWNTO 0);

BEGIN

  -- Instantiate the Unit Under Test (UUT)
  uut: dec_counter_mod5
    PORT MAP (
      i_resetBar => i_resetBar,
      i_clk      => i_clk,
      i_dec      => i_dec,
      o_done     => o_done,
      o_q        => o_q
    );

  -- Clock Generation
  clk_process : PROCESS
  BEGIN
    WHILE TRUE LOOP
      i_clk <= '0';
      WAIT FOR 10 ns;
      i_clk <= '1';
      WAIT FOR 10 ns;
    END LOOP;
  END PROCESS;

  -- Stimulus Process
  stim_proc: PROCESS
  BEGIN
    -- Initial Reset
    i_resetBar <= '0';
    i_dec <= '0';
    WAIT FOR 25 ns;
    i_resetBar <= '1';  -- Release reset
    i_dec <= '1';       -- Enable decrement

    -- Run through several clock cycles
    FOR i IN 0 TO 10 LOOP
      WAIT FOR 20 ns;
    END LOOP;

    -- Disable decrement
    i_dec <= '0';
    WAIT FOR 40 ns;

    -- Re-enable decrement
    i_dec <= '1';
    WAIT FOR 100 ns;

    -- End simulation
    WAIT;
  END PROCESS;

END behavior;