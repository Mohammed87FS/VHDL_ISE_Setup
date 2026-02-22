----------------------------------------------------------------------------------
-- 1.1.4 Binär zu dezimal Encoder
-- DiS 1 Übungen - 1-aus-10 Decoder
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity encoder_binaer_zu_dezimal is
port (
    b : in  std_logic_vector(3 downto 0);
    d : out std_logic_vector(9 downto 0)
);
end encoder_binaer_zu_dezimal;

architecture Behavioral of encoder_binaer_zu_dezimal is
begin
    with b select
        d <= "0000000001" when "0000",
             "0000000010" when "0001",
             "0000000100" when "0010",
             "0000001000" when "0011",
             "0000010000" when "0100",
             "0000100000" when "0101",
             "0001000000" when "0110",
             "0010000000" when "0111",
             "0100000000" when "1000",
             "1000000000" when "1001",
             "0000000000" when others;
end Behavioral;
