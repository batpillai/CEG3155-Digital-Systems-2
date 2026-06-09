LIBRARY ieee;
USE ieee.STD_LOGIC_1164.all;

ENTITY RMask is
	port(
		i_clk 		: in STD_LOGIC;
		i_resetBar 	: in STD_LOGIC;
		i_en		: in STD_LOGIC;
		o_bus 		: out STD_LOGIC_VECTOR(7 downto 0));
END RMask;

ARCHITECTURE rtl OF RMask IS
	SIGNAL int_q		: STD_LOGIC_VECTOR(7 downto 0);
BEGIN

	bit7 : ENTITY work.dFFas_EN(rtl)
		port map(
		i_d => int_q(0),
		i_clk => i_clk,
		i_setBar => i_resetBar,
		i_en => i_en,
		o_q => int_q(7),
		o_qBar => OPEN);

	bit6 : ENTITY work.dFFar_EN(rtl)
		port map(
		i_d => int_q(7),
		i_clk => i_clk,
		i_resetBar => i_resetBar,
		i_en => i_en,
		o_q => int_q(6),
		o_qBar => OPEN);

	bit5 : ENTITY work.dFFar_EN(rtl)
		port map(
		i_d => int_q(6),
		i_clk => i_clk,
		i_resetBar => i_resetBar,
		i_en => i_en,
		o_q => int_q(5),
		o_qBar => OPEN);

	bit4 : ENTITY work.dFFar_EN(rtl)
		port map(
		i_d => int_q(5),
		i_clk => i_clk,
		i_resetBar => i_resetBar,
		i_en => i_en,
		o_q => int_q(4),
		o_qBar => OPEN);

	bit3 : ENTITY work.dFFar_EN(rtl)
		port map(
		i_d => int_q(4),
		i_clk => i_clk,
		i_resetBar => i_resetBar,
		i_en => i_en,
		o_q => int_q(3),
		o_qBar => OPEN);

	bit2 : ENTITY work.dFFar_EN(rtl)
		port map(
		i_d => int_q(3),
		i_clk => i_clk,
		i_resetBar => i_resetBar,
		i_en => i_en,
		o_q => int_q(2),
		o_qBar => OPEN);
	
	bit1 : ENTITY work.dFFar_EN(rtl)
		port map(
		i_d => int_q(2),
		i_clk => i_clk,
		i_resetBar => i_resetBar,
		i_en => i_en,
		o_q => int_q(1),
		o_qBar => OPEN);

	bit0 : ENTITY work.dFFar_EN(rtl)
		port map(
		i_d => int_q(1),
		i_clk => i_clk,
		i_resetBar => i_resetBar,
		i_en => i_en,
		o_q => int_q(0),
		o_qBar => OPEN);

	-- Output Driver
	o_bus <= int_q;

END rtl;