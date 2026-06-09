LIBRARY ieee;
USE ieee.STD_LOGIC_1164.all;

ENTITY eightBitReg is
	port(
		i_bus		: in STD_LOGIC_VECTOR (7 downto 0);
		i_clk 		: in STD_LOGIC;
		i_resetBar 	: in STD_LOGIC;
		i_en		: in STD_LOGIC;
		o_bus	: out STD_LOGIC_VECTOR(7 downto 0));
END eightBitReg;

ARCHITECTURE rtl OF eightBitReg is
BEGIN
	gen_DFF : FOR i IN 0 TO 7 GENERATE
		dFF : ENTITY work.dFFar_EN(rtl)
			port map(
				i_d 		=> i_bus(i),
				i_clk 		=> i_clk,
				i_resetBar	=> i_resetBar,
				i_en		=> i_en,
				o_q		=> o_bus(i),
				o_qBar		=> OPEN);
		
	END GENERATE;
END rtl;