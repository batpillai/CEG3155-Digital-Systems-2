LIBRARY ieee;
USE ieee.STD_LOGIC_1164.all;

ENTITY controlpath IS
	port(
		GClock, GReset			: in STD_LOGIC;
		LR, LBarR, LRBar, LBarRBar	: in STD_LOGIC; -- Status Signals
		initialize_reg, ld_Display	: out STD_LOGIC; -- Control Signals
		shiftL, shiftR			: out STD_LOGIC); -- More Control Signals
END controlpath;

ARCHITECTURE rtl OF controlpath IS
	SIGNAL GReset_AL				: STD_LOGIC; -- Active Low GReset
	SIGNAL int_s0, int_s1, int_s2, int_s3, int_s4	: STD_LOGIC; -- States
BEGIN
	dFF_s0 : ENTITY work.dFFas(rtl)
		port map(
			i_d 		=> '0',
			i_clk 		=> GClock,
			i_setBar	=> GReset_AL,
			o_q		=> int_s0,
			o_qBar		=> OPEN);
	
	dFF_s1: ENTITY work.dFFar(rtl)
		port map(
			i_d 		=> LR,
			i_clk 		=> GClock,
			i_resetBar	=> GReset_AL,
			o_q		=> int_s1,
			o_qBar		=> OPEN);

	dFF_s2: ENTITY work.dFFar(rtl)
		port map(
			i_d 		=> LRBar,
			i_clk 		=> GClock,
			i_resetBar	=> GReset_AL,
			o_q		=> int_s2,
			o_qBar		=> OPEN);

	dFF_s3: ENTITY work.dFFar(rtl)
		port map(
			i_d 		=> LBarR,
			i_clk 		=> GClock,
			i_resetBar	=> GReset_AL,
			o_q		=> int_s3,
			o_qBar		=> OPEN);

	dFF_s4: ENTITY work.dFFar(rtl)
		port map(
			i_d 		=> LBarRBar,
			i_clk 		=> GClock,
			i_resetBar	=> GReset_AL,
			o_q		=> int_s4,
			o_qBar		=> OPEN);
	
	-- Set Active High Clock input to Active Low Clock
	GReset_AL <= not GReset;

	-- Output Drivers
	initialize_reg <= int_s0;
	ld_Display <= int_s1 or int_s2 or int_s3 or int_s4;
	shiftL	   <= int_s1 or int_s2;
	shiftR	   <= int_s1 or int_s3;
end rtl;