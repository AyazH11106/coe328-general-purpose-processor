library ieee;
use ieee.std_logic_1164.all;
entity fsm9 is
	port
	(
		c1k : in std_logic;
		data_in : in std_logic;
		reset : in std_logic;
		student_id : out std_logic_vector (3 downto 0);
		current_state : out std_logic_vector(3 DOWNTO 0);
		odd_even_display : out std_logic_vector(6 downto 0)  -- 7-segment display output 
		);

end entity;
architecture fsm of fsm9 is
	type state_type is (s0, s1, s2, s3, s4, s5, s6, s7, s8);
	signal yfsm : state_type;
begin 
	process (c1k, reset)
	begin
		if reset = '0' then
			yfsm <= s0;
		elsif (c1k 'EVENT AND c1k = '1') then
		
		case yfsm is 
			when s0=>
				if (data_in = '1') then
				 yfsm <= s1;
				else 
				 yfsm <= s0;
				end if;
			when s1=>
				if (data_in = '1') then
				 yfsm <= s2;
				else 
				 yfsm <= s1;
				end if;
			when s2=> 
				if (data_in = '1') then
				 yfsm <= s3;
				else 
				 yfsm <= s2;
				end if;
			when s3=>
				if (data_in = '1') then
				 yfsm <= s4;
				else 
				 yfsm <= s3;
				end if;
			when s4=>
				if (data_in = '1') then
				 yfsm <= s5;
				else 
				 yfsm <= s4;
				end if;
			when s5=> 
				if (data_in = '1') then
				 yfsm <= s6;
				else 
				 yfsm <= s5;
				end if;
			when s6=>
				if (data_in = '1') then
				 yfsm <= s7;
				else 
				 yfsm <= s6;
				end if;
			when s7=>
				if (data_in = '1') then
				 yfsm <= s8;
				else 
				 yfsm <= s7;
				end if;
			when s8=>
				if (data_in = '1') then
				 yfsm <= s0;
				else 
				 yfsm <= s8;
				end if;
				
		end case;
	end if;
end process;

process (yfsm, data_in)
begin
        case yfsm is
            when s0 =>
                student_id <= "0001"; --1
                current_state <= "0000";
                odd_even_display <= "0010001"; -- 'y' on 7-segment (odd parity)
            when s1 =>
                student_id <= "0010"; --2
                current_state <= "0001";
                odd_even_display <= "0010001"; -- 'y' on 7-segment (odd parity)
            when s2 => 
                student_id <= "0011"; --3
                current_state <= "0010";
                odd_even_display <= "0101011"; -- 'n' on 7-segment (even parity)
            when s3 =>
                student_id <= "0100"; --4
                current_state <= "0011";
                odd_even_display <= "0010001"; -- 'y' on 7-segment (odd parity)
            when s4 =>
                student_id <= "0101"; --5
                current_state <= "0100";
                odd_even_display <= "0101011"; -- 'n' on 7-segment (even parity)
            when s5 => 
                student_id <= "0110"; --6
                current_state <= "0101";
                odd_even_display <= "0101011"; -- 'n' on 7-segment (even parity)
            when s6 =>
                student_id <= "0111"; --7
                current_state <= "0110";
                odd_even_display <= "0010001"; -- 'y' on 7-segment (odd parity)
            when s7 =>
                student_id <= "1000"; --8
                current_state <= "0111";
                odd_even_display <= "0010001"; -- 'y' on 7-segment (odd parity)
            when s8 =>
                student_id <= "1001"; --9
                current_state <= "1000";
                odd_even_display <= "0101011"; -- 'n' on 7-segment (even parity)
        end case;

end process;	
END fsm;
