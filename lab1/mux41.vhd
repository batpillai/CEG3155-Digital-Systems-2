LIBRARY ieee;
USE ieee.STD_LOGIC_1164.all;

ENTITY mux41 is
	port (i_A, i_B, i_C, i_D, i_s0, i_s1 : in STD_LOGIC; o : out STD_LOGIC);
END mux41;

ARCHITECTURE rtl OF mux41 is
	SIGNAL int_o1, int_o2, final_o : STD_LOGIC;
BEGIN
	top_mux : ENTITY work.mux21(rtl)
			port map(i_A => i_A, i_B => i_B, i_s => i_s0, o => int_o1);
	
	bottom_mux : ENTITY work.mux21(rtl)
			port map(i_A => i_C, i_B => i_D, i_s => i_s0, o => int_o2);
	
	final_mux : ENTITY work.mux21(rtl)
			port map(i_A => int_o1, i_B => int_o2, i_s => i_s1, o => final_o);
	
	o <= final_o;
end rtl;