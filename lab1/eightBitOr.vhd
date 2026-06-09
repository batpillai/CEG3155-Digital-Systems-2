LIBRARY ieee;
USE ieee.STD_LOGIC_1164.all;

ENTITY eightBitOr is
	port(
		i_A		: in STD_LOGIC_VECTOR(7 downto 0);
		i_B		: in STD_LOGIC_VECTOR(7 downto 0);
		o		: out STD_LOGIC_VECTOR(7 downto 0));
END eightBitOr;

ARCHITECTURE rtl of eightBitOr is
BEGIN
	gen_or: FOR i in 0 to 7 GENERATE
		o(i) <= i_A(i) or i_B(i);
	end GENERATE;
end rtl;