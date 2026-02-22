----------------------------------------------------------------------------------
-- 1.1.8 4-Kanal Demultiplexer
-- DiS 1 Übungen
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity demultiplexer_1_zu_4 is
port (
    d  : in  std_logic;
    EN : in  std_logic;
    a  : in  std_logic_vector(1 downto 0);
    y  : out std_logic_vector(3 downto 0)
);
end demultiplexer_1_zu_4;

architecture Behavioral of demultiplexer_1_zu_4 is
begin
    process(EN, a, d)
    begin
        if EN = '0' then
            y <= "0000";
        else
            case a is
                when "00" => y <= "000" & d;
                when "01" => y <= "00" & d & "0";
                when "10" => y <= "0" & d & "00";
                when "11" => y <= d & "000";
                when others => y <= "0000";
            end case;
        end if;
    end process;
end Behavioral;
