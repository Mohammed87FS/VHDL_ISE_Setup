----------------------------------------------------------------------------------
-- 1.1.2 1-aus-n Decoder
-- DiS 1 Übungen
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decoder_1_aus_4 is
port (
    a : in  std_logic_vector(1 downto 0);
    y : out std_logic_vector(3 downto 0)
);
end decoder_1_aus_4;

architecture Behavioral of decoder_1_aus_4 is
begin
    with a select
        y <= "0001" when "00",
             "0010" when "01",
             "0100" when "10",
             "1000" when "11",
             "0000" when others;
end Behavioral;
