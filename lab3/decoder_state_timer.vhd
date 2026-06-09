LIBRARY ieee;
USE ieee.STD_LOGIC_1164.all;

ENTITY decoder_state_timer IS
  PORT(
    i_state           : in STD_LOGIC_VECTOR(2 downto 0);
    o_setCounter      : out STD_LOGIC_VECTOR(3 downto 0)
  );
END decoder_state_timer;

ARCHITECTURE rtl OF decoder_state_timer IS
BEGIN
  o_setCounter(0) <= i_state(2) or i_state(1) or i_state(0);
  o_setCounter(1) <= (not i_state(0)) or i_state(1);
  o_setCounter(2) <= not (i_state(1) and i_state(0));
  o_setCounter(3) <= (not i_state(1)) or i_state(0);
END rtl;