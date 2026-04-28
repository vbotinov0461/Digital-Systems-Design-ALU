library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity R2sseg is --upper 4 bits
    port (result  : in std_logic_vector(3 downto 0);
			 sign : in std_logic;
			 signout : out std_logic_vector(0 to 6);
   		 neg : out std_logic;
   		 leds : out std_logic_vector(0 to 6));
end R2sseg;

architecture Behavior of R2sseg is
begin
    process (result)
    begin
   	 case result is          --abcdefg
   		when "0000" => leds <= not("1111110"); --0
			when "0001" => leds <= not("0110000"); --1
			when "0010" => leds <= not("1101101"); --2
			when "0011" => leds <= not("1111001"); --3
			when "0100" => leds <= not("0110011"); --4
			when "0101" => leds <= not("1011011"); --5
			when "0110" => leds <= not("1011111"); --6
			when "0111" => leds <= not("1110000"); --7
			when "1000" => leds <= not("1111111"); --8
			when "1001" => leds <= not("1110011"); --9
			when "1010" => leds <= not("1110111"); --10(A)
			when "1011" => leds <= not("0011111"); --11(B)
			when "1100" => leds <= not("1001110"); --12(C)
			when "1101" => leds <= not("0111101"); --13(D)
			when "1110" => leds <= not("1001111"); --14(E)
			when "1111" => leds <= not("1000111"); --15(F)
			when others => leds <= not("0011101"); --o
   	 end case;
		 if (sign <= '1') then signout <= not("0000001");
		end if;
    end process;
end Behavior;