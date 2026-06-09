LIBRARY ieee;
USE ieee.STD_LOGIC_1164.ALL;

ENTITY tb_decoder_state_timer IS
END tb_decoder_state_timer;

ARCHITECTURE behavior OF tb_decoder_state_timer IS

  -- Component Declaration
  COMPONENT decoder_state_timer
    PORT(
      i_state      : IN  STD_LOGIC_VECTOR(2 downto 0);
      o_setCounter : OUT STD_LOGIC_VECTOR(3 downto 0)
    );
  END COMPONENT;

  -- Signals for DUT
  SIGNAL i_state      : STD_LOGIC_VECTOR(2 downto 0) := "000";
  SIGNAL o_setCounter : STD_LOGIC_VECTOR(3 downto 0);

BEGIN

  -- Instantiate the Unit Under Test (UUT)
  uut: decoder_state_timer
    PORT MAP (
      i_state      => i_state,
      o_setCounter => o_setCounter
    );

  -- Stimulus Process
  stim_proc: PROCESS
  BEGIN
    -- Test state 000
    i_state <= "000";
    WAIT FOR 10 ns;

    -- Test state 001
    i_state <= "001";
    WAIT FOR 10 ns;

    -- Test state 011
    i_state <= "011";
    WAIT FOR 10 ns;

    -- Test state 010
    i_state <= "010";
    WAIT FOR 10 ns;

    -- Test state 100
    i_state <= "100";
    WAIT FOR 10 ns;

    -- End simulation
    WAIT;
  END PROCESS;

END behavior;