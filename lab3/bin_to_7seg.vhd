LIBRARY ieee;
USE ieee.STD_LOGIC_1164.ALL;

ENTITY bin_to_7seg IS
	PORT(
		A					: in STD_LOGIC;
		B					: in STD_LOGIC;
		C					: in STD_LOGIC;
		D					: in STD_LOGIC;
		o_firstDigit	: out STD_LOGIC_VECTOR(0 to 6);
		o_secondDigit	: out STD_LOGIC_VECTOR(0 to 6)
	);
END bin_to_7seg;

ARCHITECTURE rtl OF bin_to_7seg IS
	SIGNAL int_firstDigit					: STD_LOGIC_VECTOR(0 to 6);
	SIGNAL int_secondDigit					: STD_LOGIC_VECTOR(0 to 6);
	SIGNAL int_firstDigit_repeated		: STD_LOGIC;
BEGIN

	-- Concurrent Signals
	
	-- First Digit
	int_firstDigit_repeated <= (not A) or (not B and not C);
	int_firstDigit <= int_firstDigit_repeated & '1' & '1' & int_firstDigit_repeated & int_firstDigit_repeated & int_firstDigit_repeated & '0';
	
	-- Second Digit
	int_secondDigit(0) <= (A xor C) or (B xnor D);
	int_secondDigit(1) <= ((not A) and C and D) or (A and (not C)) or (A and (not D)) or (not B) or ((not C) and (not D));
	int_secondDigit(2) <= (A xnor C) or (B xnor C) or D;
	int_secondDigit(3) <= ((not A) and (not B) and C) or ((not A) and C and (not D))  or (A and B and D) or (A and (not C)) or ((not B) and (not D)) or (B and (not C) and D);
	int_secondDigit(4) <= ((not A) and C and (not D)) or (A and (not C) and (not D)) or ((not B) and (not D));
	int_secondDigit(5) <= ((not A) and B and (not C)) or (A and (not B) and (not C)) or (A and B and C) or (A and C and (not D)) or (B and C and (not D)) or ((not B) and (not C) and (not D));
	int_secondDigit(6) <= ((not A) and (not B) and C) or (A and B) or (A and (not C)) or (B and (not C)) or (B and (not D));
	
	-- Output Drivers
	o_firstDigit <= not int_firstDigit;
	o_secondDigit <= not int_secondDigit;
END;