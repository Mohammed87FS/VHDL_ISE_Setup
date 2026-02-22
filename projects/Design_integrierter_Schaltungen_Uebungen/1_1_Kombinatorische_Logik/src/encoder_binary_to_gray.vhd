----------------------------------------------------------------------------------
-- 1.1.6 Binär zu Gray Code Encoder
-- DiS 1 Übungen - g(i) = b(i) xor b(i+1), g(3) = b(3)
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity encoder_binary_to_gray is
port (
    b : in  std_logic_vector(3 downto 0);
    g : out std_logic_vector(3 downto 0)
);
end encoder_binary_to_gray;

architecture Behavioral of encoder_binary_to_gray is
begin
    g(3) <= b(3);
    g(2) <= b(3) xor b(2);
    g(1) <= b(2) xor b(1);
    g(0) <= b(1) xor b(0);
end Behavioral;
