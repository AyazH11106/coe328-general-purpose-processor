library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.NUMERIC_STD.ALL;

entity alu_core2 is
    port(
        Clock   : in std_logic;
        A, B    : in unsigned(7 downto 0);
        student_id : in unsigned(3 downto 0);
        OP      : in unsigned(15 downto 0);
        sign     : out std_logic;
        R1      : out unsigned(3 downto 0);
        R2      : out unsigned(3 downto 0)
    );
end alu_core2;

architecture calculation of alu_core2 is
    signal Result : unsigned(7 downto 0) := (others => '0');
begin

    -- COMBINATIONAL PROCESS (no clock dependency)
    process(A, B, OP)
    begin
        case OP is
            when "0000000000000001" => 
                -- Subtraction: A - B (not absolute value)
				if A >= B then
						Result <= A - B;
						sign <= '0';
				else
					-- For A < B, use 2's complement for negative result
					Result <= (NOT(B - A)) + 1;  -- Proper 2's complement
					sign <= '1';
				end if;
                
            when "0000000000000010" => 
                -- Function 2: Produce the 2's complement of B
                Result <= (NOT B) + 1;
                sign <= '0';
                
            when "0000000000000100" => 
                -- Function 3: Swap lower 4 bits of A with lower 4 bits of B
                Result <= A(7 downto 4) & B(3 downto 0);
                sign <= '0';
                
            when "0000000000001000" => 
                -- Function 4: Produce null on output
                Result <= "00000000";
                sign <= '0';
                
            when "0000000000010000" => 
                -- Function 5: Decrement B by 5
                Result <= B - 5;
                sign <= '0';
                
            when "0000000000100000" => 
                -- Function 6: Invert bit-significance order of A (reverse bits)
                Result <= A(0) & A(1) & A(2) & A(3) & A(4) & A(5) & A(6) & A(7);
                sign <= '0';
                
            when "0000000001000000" => 
                -- Function 7: Shift B left by 3 bits, input bit = 1
                Result <= B(4 downto 0) & "111";
                sign <= '0';
                
            when "0000000010000000" => 
                -- Function 8: Increment A by 3
                Result <= A + 3;
                sign <= '0';
                
            when "0000000100000000" => 
                -- Function 9: Invert all bits of B
                Result <= NOT B;
                sign <= '0';
                
            when others =>
                Result <= (others => '0');
                sign <= '0';
        end case;
    end process;

    R1 <= Result(3 downto 0);
    R2 <= Result(7 downto 4);

end calculation;
