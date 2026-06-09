LIBRARY ieee;
USE ieee.STD_LOGIC_1164.ALL;

ENTITY hardware IS
	PORT(
	  i_resetBar         : in STD_LOGIC;
	  i_clk              : in STD_LOGIC;
	  i_sscs             : in STD_LOGIC;
	  i_mainStreet_timer : in STD_LOGIC_VECTOR(3 downto 0);
	  i_sideStreet_timer : in STD_LOGIC_VECTOR(3 downto 0);
	  o_MST              : out STD_LOGIC_VECTOR(2 downto 0);
	  o_SST              : out STD_LOGIC_VECTOR(2 downto 0);
	  o_LCD1					: out STD_LOGIC_VECTOR(0 to 6);
	  o_LCD0					: out STD_LOGIC_VECTOR(0 to 6)
	);
END hardware;

ARCHITECTURE rtl OF hardware IS
	SIGNAL int_clk				: STD_LOGIC;
	SIGNAL int_currentTimer	: STD_LOGIC_VECTOR(3 downto 0);
BEGIN
	lab3 : ENTITY work.lab3(rtl)
		PORT MAP(
			i_resetBar			 => i_resetBar,
			i_clk					 => int_clk,
			i_sscs				 => i_sscs,
			i_mainStreet_timer => i_mainStreet_timer,
			i_sideStreet_timer => i_sideStreet_timer,
			o_MST					 => o_MST,
			o_SST					 => o_SST,
			o_currentTimer		 => int_currentTimer
		);
		
	clk_divider : ENTITY work.clk_div
		PORT MAP(
			clock_25Mhz			 => i_clk,
			clock_1Hz			 => int_clk
		);
	bin_to_7seg : ENTITY work.bin_to_7seg(rtl)
		PORT MAP(
			A					=> int_currentTimer(3),
			B					=> int_currentTimer(2),
			C					=> int_currentTimer(1),
			D					=> int_currentTimer(0),
			o_firstDigit	=> o_LCD1,
			o_secondDigit	=> o_LCD0
		);

END rtl;