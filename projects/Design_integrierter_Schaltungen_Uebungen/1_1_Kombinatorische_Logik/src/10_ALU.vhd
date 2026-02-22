----------------------------------------------------------------------------------
-- 1.1.10 4-Bit ALU
-- DiS 1 Übungen
-- S=000: not A | S=001: A or B | S=010: A and B | S=011: A xor B
-- S=100: A+B+Cin | S=101: A-B-Cin | S=110: shift left | S=111: shift right
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity ALU is
port (
    A   : in  std_logic_vector(3 downto 0);
    B   : in  std_logic_vector(3 downto 0);
    Cin : in  std_logic;
    S   : in  std_logic_vector(2 downto 0);
    Y   : out std_logic_vector(3 downto 0);
    Cout: out std_logic
);
end ALU;

architecture Behavioral of ALU is
    signal sum, diff : std_logic_vector(4 downto 0);
begin
    sum <= ('0' & A) + B + Cin;
    diff <= ('0' & A) - B - Cin;

    process(A, B, Cin, S, sum, diff)
    begin
        Cout <= '0';
        case S is
            when "000" => Y <= not A;
            when "001" => Y <= A or B;
            when "010" => Y <= A and B;
            when "011" => Y <= A xor B;
            when "100" => Y <= sum(3 downto 0); Cout <= sum(4);
            when "101" => Y <= diff(3 downto 0); Cout <= diff(4);
            when "110" => Y <= A(2 downto 0) & '0';  -- shift left
            when "111" => Y <= '0' & A(3 downto 1);   -- shift right
            when others => Y <= (others => '0');
        end case;
    end process;
end Behavioral;
