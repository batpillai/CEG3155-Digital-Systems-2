LIBRARY ieee;
USE ieee.STD_LOGIC_1164.all;

ENTITY dFFar_EN is
	port(
		i_d 		: in STD_LOGIC;
		i_clk 		: in STD_LOGIC;
		i_resetBar	: in STD_LOGIC;
		i_en		: in STD_LOGIC;
		o_q		: out STD_LOGIC;
		o_qBar		: out STD_LOGIC);

end dFFar_EN;

ARCHITECTURE rtl OF dFFar_EN IS
	SIGNAL o_mux		: STD_LOGIC;
	SIGNAL int_q		: STD_LOGIC;
	SIGNAL int_qBar		: STD_LOGIC;
BEGIN
	dFF : ENTITY work.dFFar(rtl)
		port map(
			i_d => o_mux, 
			i_clk => i_clk, 
			i_resetBar => i_resetBar, 
			o_q => int_q, 
			o_qBar => int_qBar);
	
	pre_mux : ENTITY work.mux21(rtl)
		port map(
			i_A => int_q, 
			i_B => i_d, 
			i_s => i_en,
			o => o_mux);
	
	-- Output Drivers
	o_q <= int_q;
	o_qBar <= int_qBar;
END rtl;

ARCHITECTURE behav OF dFFar_EN IS
	SIGNAL int_q : STD_LOGIC;

BEGIN

oneBitRegister:
PROCESS(i_resetBar, i_clk)
BEGIN
	IF (i_resetBar = '0') THEN
		int_q	<= '0';
	ELSIF (i_clk'EVENT and i_clk = '1') THEN
		IF (i_en = '1') THEN
			int_q	<=	i_d;
		END IF;
	END IF;
END PROCESS oneBitRegister;

	--  Output Driver

	o_q		<=	int_q;
	o_qBar		<=	not(int_q);

END behav;