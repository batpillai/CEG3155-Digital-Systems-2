LIBRARY ieee;
USE ieee.STD_LOGIC_1164.all;

ENTITY datapath is
	port(
		GClock, GReset, Left, Right			: in STD_LOGIC; -- Inputs
		initialize_reg					: in STD_LOGIC; -- Initialize Registers (State 0) 
		shift_L, shift_R, ld_Display			: in STD_LOGIC; -- Command Signals
		o_LR, o_LBarR, o_LRBar, o_LBarRBar			: out STD_LOGIC; -- Status Signals
		displayOut					: out STD_LOGIC_VECTOR(7 downto 0)); -- Output  
END datapath;

ARCHITECTURE rtl OF datapath IS
	SIGNAL int_initialize, GReset_AL		: STD_LOGIC;
	SIGNAL int_LMask 				: STD_LOGIC_VECTOR(7 downto 0);
	SIGNAL int_RMask 				: STD_LOGIC_VECTOR(7 downto 0);
	SIGNAL int_OR_LRMask				: STD_LOGIC_VECTOR(7 downto 0);
	SIGNAL int_mux					: STD_LOGIC_VECTOR(7 downto 0);
	SIGNAL int_displayOut 				: STD_LOGIC_VECTOR(7 downto 0);
BEGIN
	LMASK 		: ENTITY work.LMask(rtl)
				port map(i_clk => GClock, i_resetBar => int_initialize, i_en => shift_L, o_bus => int_LMask);
	RMASK 		: ENTITY work.RMask(rtl)
				port map(i_clk => GClock, i_resetBar => int_initialize, i_en => shift_R, o_bus => int_RMask);
	bitwiseOr 	: ENTITY work.eightBitOr(rtl)
				port map(i_A => int_LMask, i_B => int_RMask, o => int_OR_LRMask);
	bitwiseMux41	: ENTITY work.eightBitMux41(rtl)
				port map(i_A => "00000000", i_B => int_LMask, i_C => int_RMask, i_D => int_OR_LRMask, i_s0 => shift_L, i_s1 => shift_R,
						o => int_mux);
	display		: ENTITY work.eightBitReg(rtl)
				port map(i_bus => int_mux, i_clk => GClock, i_resetBar => int_initialize, i_en => ld_Display, 
					o_bus => int_displayOut);

	
	-- Set Active High Clock input to Active Low Clock
	int_initialize <= not (GReset or initialize_reg); 

	-- Status Signals
	o_LR <= Left and Right;
	o_LBarR <= (not Left) and Right;
	o_LRBar <= Left and (not Right);
	o_LBarRBar <= (not Left) and (not Right);

 	-- Output Drivers
	displayOut <= int_displayOut;
END rtl;