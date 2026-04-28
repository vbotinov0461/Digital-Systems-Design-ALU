library ieee;
use ieee.std_logic_1164.all;

entity reg2 is
	port (B : in std_logic_vector(7 downto 0); --B
			Reset, Clock : in std_logic ; --1 bit clock and 1 bit reset
			Q : out std_logic_vector(7 downto 0)); -- output
end reg2;

architecture Behavior of reg2 is
begin
	process (Reset, Clock) 
	begin
		if Reset = '0' then --when reset = 0 the latches don't operate
			Q <= "00000000";
		elsif Clock 'Event and Clock = '1' then --level sensitive based on clock
			Q <= B;
		end if; 
	end process;
end Behavior;