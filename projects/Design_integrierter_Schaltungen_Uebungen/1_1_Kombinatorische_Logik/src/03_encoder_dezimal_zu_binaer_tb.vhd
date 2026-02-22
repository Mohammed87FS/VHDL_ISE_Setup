----------------------------------------------------------------------------------
-- Testbench: encoder_dezimal_zu_binaer
-- DiS 1 Übungen
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity encoder_dezimal_zu_binaer_tb is
end encoder_dezimal_zu_binaer_tb;

architecture Behavioral of encoder_dezimal_zu_binaer_tb is
    component encoder_dezimal_zu_binaer
    port (
        d : in  std_logic_vector(9 downto 0);
        b : out std_logic_vector(3 downto 0)
    );
    end component;

    signal d : std_logic_vector(9 downto 0);
    signal b : std_logic_vector(3 downto 0);

begin
    uut: encoder_dezimal_zu_binaer port map (d => d, b => b);

    stim_proc: process
    begin
        d <= "0000000001"; wait for 10 ns;  -- b = 0000
        d <= "0000000010"; wait for 10 ns;  -- b = 0001
        d <= "0000000100"; wait for 10 ns;  -- b = 0010
        d <= "0000001000"; wait for 10 ns;  -- b = 0011
        d <= "0000010000"; wait for 10 ns;  -- b = 0100
        d <= "0000100000"; wait for 10 ns;  -- b = 0101
        d <= "0001000000"; wait for 10 ns;  -- b = 0110
        d <= "0010000000"; wait for 10 ns;  -- b = 0111
        d <= "0100000000"; wait for 10 ns;  -- b = 1000
        d <= "1000000000"; wait for 10 ns;  -- b = 1001
        wait;
    end process;
end Behavioral;
