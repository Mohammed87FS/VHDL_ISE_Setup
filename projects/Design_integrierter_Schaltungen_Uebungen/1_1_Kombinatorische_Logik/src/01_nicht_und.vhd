----------------------------------------------------------------------------------
-- 1.1.1 Logik Gatter: NAND-Gatter mit 3 Eingängen
-- DiS 1 Übungen
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity nicht_und is
port (
    A : in  std_logic;
    B : in  std_logic;
    C : in  std_logic;
    Y : out std_logic
);
end nicht_und;

architecture Behavioral of nicht_und is
begin
    Y <= not (A and B and C);
end Behavioral;
