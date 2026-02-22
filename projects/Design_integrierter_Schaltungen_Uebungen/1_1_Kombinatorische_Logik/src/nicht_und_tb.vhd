----------------------------------------------------------------------------------
-- Testbench: nicht_und (NAND-Gatter mit 3 Eingängen)
-- DiS 1 Übungen
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity nicht_und_tb is
end nicht_und_tb;

architecture Behavioral of nicht_und_tb is
    component nicht_und
    port (
        A : in  std_logic;
        B : in  std_logic;
        C : in  std_logic;
        Y : out std_logic
    );
    end component;

    signal A, B, C, Y : std_logic;

begin
    uut: nicht_und port map (A => A, B => B, C => C, Y => Y);

    stim_proc: process
    begin
        -- Alle 8 Eingabekombinationen testen
        A <= '0'; B <= '0'; C <= '0'; wait for 10 ns;  -- Y = 1
        A <= '0'; B <= '0'; C <= '1'; wait for 10 ns;  -- Y = 1
        A <= '0'; B <= '1'; C <= '0'; wait for 10 ns;  -- Y = 1
        A <= '0'; B <= '1'; C <= '1'; wait for 10 ns;  -- Y = 1
        A <= '1'; B <= '0'; C <= '0'; wait for 10 ns;  -- Y = 1
        A <= '1'; B <= '0'; C <= '1'; wait for 10 ns;  -- Y = 1
        A <= '1'; B <= '1'; C <= '0'; wait for 10 ns;  -- Y = 1
        A <= '1'; B <= '1'; C <= '1'; wait for 10 ns;  -- Y = 0 (NAND!)
        wait;
    end process;
end Behavioral;
