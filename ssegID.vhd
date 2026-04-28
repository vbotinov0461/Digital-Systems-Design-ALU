library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity ssegID is
    port (id  : in std_logic_vector(3 downto 0);
			 p : in std_logic;
			 parity : out std_logic_vector(0 to 6);
   		 neg : out std_logic;
   		 leds : out std_logic_vector(0 to 6));
end ssegID;

architecture Behavior of ssegID is
begin
    process (id)
    begin
   	 case id is          	 -- abcdefg
   		 when "0000" => leds <= not("1111110");
   		 when "0001" => leds <= not("0110000");
   		 when "0100" => leds <= not("0110011");    
   		 when "0101" => leds <= not("1011011");
   		 when "0110" => leds <= not("1011111");
   		 when others => leds <= not("1001111");
   	 end case;
		 if (p <= '1') then parity <= not("0111011"); -- y
		 elsif (p <= '0') then parity <= not("0010101"); -- n
		end if;
    end process;
end Behavior;
