----------------------------------------------------------------------------------
-- 1.1.5 Gray Code zu binär Encoder
-- DiS 1 Übungen
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity encoder_gray_to_binary is
port (
    g : in  std_logic_vector(3 downto 0);
    b : out std_logic_vector(3 downto 0)
);
end encoder_gray_to_binary;

architecture Behavioral of encoder_gray_to_binary is
begin
    with g select
        b <= "0000" when "0000",
             "0001" when "0001",
             "0010" when "0011",
             "0011" when "0010",
             "0100" when "0110",
             "0101" when "0111",
             "0110" when "0101",
             "0111" when "0100",
             "1000" when "1100",
             "1001" when "1101",
             "1010" when "1111",
             "1011" when "1110",
             "1100" when "1010",
             "1101" when "1011",
             "1110" when "1001",
             "1111" when "1000",
             "0000" when others;
end Behavioral;
