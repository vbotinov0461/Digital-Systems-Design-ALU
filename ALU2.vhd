library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.numeric_std.all;

entity ALU2 is
	port (Clock : in std_logic;
			A, B : in unsigned(7 downto 0);
			S : in unsigned(3 downto 0);
			OP : in unsigned (15 downto 0);
			Neg : out std_logic; -- Is the result negative? Set -ive bit output
			student_id : out unsigned(3 downto 0);
			R1 : out unsigned(3 downto 0);
			R2 : out unsigned(3 downto 0));
end ALU2;

architecture calculation of ALU2 is -- temporary signal declarations
	signal Reg1, Reg2, Result : unsigned(7 downto 0) := (others => '0');
	signal Reg4 : unsigned (0 to 7);
	begin
		Reg1 <= A; -- temporarily store A in the variable Reg1
		Reg2 <= B; -- temporarily store B in the variable Reg2
		process (Clock, OP)
		begin
			if (rising_edge(Clock)) then
				case OP is
					when "0000000000000001" => Result <= Reg1 - Reg2; Neg <= '1'; --Produce the difference between A and B
					when "0000000000000010" => Result <= not(Reg2) + "0001"; Neg <= '0'; --Produce the 2's complement of B
					when "0000000000000100" => Result <= Reg1(7 downto 4) & Reg2(3 downto 0); Neg <= '0';--Swap the lower 4 bits of A with the lower 4 bits of B
					when "0000000000001000" => Result <= null; Neg <= '0';--Produce null on the output
					when "0000000000010000" => Result <= Reg2 - "0101"; Neg <= '0';--Decrement B by 5
					when "0000000000100000" => --Invert the bit-significance order of A
						Result(0) <= Reg1(7);
						Result(1) <= Reg1(6);
						Result(2) <= Reg1(5);
						Result(3) <= Reg1(4);
						Result(4) <= Reg1(3);
						Result(5) <= Reg1(2);
						Result(6) <= Reg1(1);
						Result(7) <= Reg1(0);
						Neg <= '0';
					when "0000000001000000" => --Shift B to left by three bits, input bit = 1 (SHL) || G2
						Result <= Reg2;    
   						 SHIFT3 : for i in 0 to 2 loop
   							 Result <= shift_right(Result,2);
   						 end loop SHIFT3;
						Neg <= '0';
					when "0000000010000000" => Result <= Reg1 + "0011"; Neg <= '0';--Increment A by 3
					when "0000000100000000" => Result <= not(Reg2); Neg <= '0';--Invert all bits of B
					when others => Result <= "00000000";
				end case;
			end if;
		end process;
		student_id <= S;
		R1 <= Result(3 downto 0); 
		R2 <= Result(7 downto 4);
end calculation;
