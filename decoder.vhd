library ieee;
use ieee.std_logic_1164.all;

entity decoder is
	port (s   : in std_logic_vector(3 downto 0);
			En  : in std_logic;
			OP   : out std_logic_vector(0 to 15));
end decoder;

architecture Behavior of decoder is
	signal Ens : std_logic_vector(4 downto 0);
begin
	Ens <= En & s;
	with Ens select
		OP <= "0000000000000001" when "10000", --s0
			   "0000000000000010" when "10001", --s1
			   "0000000000000100" when "10010", --s2
			   "0000000000001000" when "10011", --s3
			   "0000000000010000" when "10100", --s4
			   "0000000000100000" when "10101", --s5
			   "0000000001000000" when "10110", --s6
			   "0000000010000000" when "10111", --s7
			   "0000000100000000" when "11000", --s8
				"0000000000000000" when others;
end Behavior;