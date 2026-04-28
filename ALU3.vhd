library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.numeric_std.all;

entity ALU3 is
	port (Clock : in std_logic;
			A, B : in unsigned(7 downto 0);
			S : in unsigned(3 downto 0); --S is student_id
			OP : in unsigned (15 downto 0);
			Neg : out std_logic; -- Is the result negative? Set -ive bit output
			parity : out std_logic; --output indicating y or n for sseg
			student_id : out unsigned(3 downto 0);
			R1 : out unsigned(3 downto 0);
			R2 : out unsigned(3 downto 0));
end ALU3;

architecture calculation of ALU3 is -- temporary signal declarations
	signal Reg1, Reg2, Result : unsigned(7 downto 0) := (others => '0');
	signal Reg4 : unsigned (0 to 7);
	begin
		Reg1 <= A; -- temporarily store A in the variable Reg1
		Reg2 <= B; -- temporarily store B in the variable Reg2
		process (Clock, OP)
		begin
			if (rising_edge(Clock)) then
				case OP is
					when "0000000000000001" => Result <= Reg1 + Reg2; Neg <= '0';
					when "0000000000000010" => Result <= Reg1 - Reg2; Neg <= '1';
					when "0000000000000100" => Result <= not(Reg1); Neg <= '0';
					when "0000000000001000" => Result <= not(Reg1 and Reg2); Neg <= '0';
					when "0000000000010000" => Result <= not(Reg1 or Reg2); Neg <= '0';
					when "0000000000100000" => Result <= Reg1 and Reg2; Neg <= '0';
					when "0000000001000000" => Result <= Reg1 xor Reg2; Neg <= '0';
					when "0000000010000000" => Result <= Reg1 or Reg2; Neg <= '0';
					when "0000000100000000" => Result <= Reg1 xnor Reg2; Neg <= '0';
					when others => 
				end case;
				parity <= ((S(3) xnor S(2)) and (S(1) xor S(0))) or ((S(3) xor S(2)) and (S(1) xnor S(0)));
			end if;
		end process;
		student_id <= S;
		R1 <= Result(3 downto 0); 
		R2 <= Result(7 downto 4);
end calculation;