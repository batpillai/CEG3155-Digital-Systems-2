LIBRARY ieee;
USE ieee.STD_LOGIC_1164.all;

ENTITY asm IS
	port(
		GClock			: in STD_LOGIC;
		GReset			: in STD_LOGIC;
		Right			: in STD_LOGIC;
		Left			: in STD_LOGIC;
		displayOut		: out STD_LOGIC_VECTOR(7 downto 0));
END asm;

ARCHITECTURE rtl OF asm IS
	SIGNAL initialize_reg, ld_Display, shiftL, shiftR		: STD_LOGIC; -- Control Signals
	SIGNAL LR, LBarR, LRBar, LBarRBar				: STD_LOGIC; -- Conditional Signals
	
BEGIN
	datapath : ENTITY work.datapath(rtl)
			port map(GClock => GClock, GReset => GReset, Left => Left, Right => Right, 
				initialize_reg => initialize_reg, shift_L => shiftL, shift_R => shiftR, 
				ld_Display => ld_Display, o_LR => LR, o_LBarR => LBarR, o_LRBar => LRBar, 
				o_LBarRBar => LBarRBar, displayOut => displayOut);
	controlpath : ENTITY work.controlpath(rtl)
			port map(GClock => GClock, GReset => GReset, LR => LR, LBarR => LBarR, LRBar => LRBar, 
				LBarRBar => LBarRBar, initialize_reg => initialize_reg, ld_Display => ld_Display, 
				shiftL => shiftL, shiftR => shiftR);
END rtl;