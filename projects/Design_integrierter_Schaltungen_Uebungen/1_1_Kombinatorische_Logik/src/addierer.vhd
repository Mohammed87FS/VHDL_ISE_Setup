----------------------------------------------------------------------------------
-- 1.1.9 4-Bit Addierer
-- DiS 1 Übungen - Y = A + B + Cin, Cout = Carry-Out
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity addierer is
port (
    A   : in  std_logic_vector(3 downto 0);
    B   : in  std_logic_vector(3 downto 0);
    Cin : in  std_logic;
    Y   : out std_logic_vector(3 downto 0);
    Cout: out std_logic
);
end addierer;

architecture Behavioral of addierer is
    signal sum : std_logic_vector(4 downto 0);
begin
    sum <= ('0' & A) + B + Cin;
    Y   <= sum(3 downto 0);
    Cout<= sum(4);
end Behavioral;
