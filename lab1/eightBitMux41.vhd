LIBRARY ieee;
USE ieee.STD_LOGIC_1164.all;

ENTITY eightBitMux41 is
	port(
		i_A		: in STD_LOGIC_VECTOR(7 downto 0);
		i_B		: in STD_LOGIC_VECTOR(7 downto 0);
		i_C		: in STD_LOGIC_VECTOR(7 downto 0);
		i_D		: in STD_LOGIC_VECTOR(7 downto 0);
		i_s0		: in STD_LOGIC;
		i_s1		: in STD_LOGIC;
		o		: out STD_LOGIC_VECTOR(7 downto 0));
END eightBitMux41;

ARCHITECTURE rtl of eightBitMux41 is
BEGIN
	gen_mux41 : FOR i in 0 to 7 GENERATE
	BEGIN
		mux41 : ENTITY work.mux41(rtl)
			port map(
				i_A		=> i_A(i),
				i_B		=> i_B(i),
				i_C		=> i_C(i),
				i_D		=> i_D(i),
				i_s0		=> i_s0,
				i_s1		=> i_s1,
				o		=> o(i));
	END GENERATE gen_mux41;
end rtl;