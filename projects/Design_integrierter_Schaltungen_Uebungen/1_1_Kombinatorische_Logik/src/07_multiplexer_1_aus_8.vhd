----------------------------------------------------------------------------------
-- 1.1.7 8-Kanal Multiplexer
-- DiS 1 Übungen
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity multiplexer_1_aus_8 is
port (
    EN : in  std_logic;
    a  : in  std_logic_vector(2 downto 0);
    d  : in  std_logic_vector(7 downto 0);
    y  : out std_logic
);
end multiplexer_1_aus_8;

architecture Behavioral of multiplexer_1_aus_8 is
begin
    process(EN, a, d)
    begin
        if EN = '0' then
            y <= '0';
        else
            case a is
                when "000" => y <= d(0);
                when "001" => y <= d(1);
                when "010" => y <= d(2);
                when "011" => y <= d(3);
                when "100" => y <= d(4);
                when "101" => y <= d(5);
                when "110" => y <= d(6);
                when "111" => y <= d(7);
                when others => y <= '0';
            end case;
        end if;
    end process;
end Behavioral;
