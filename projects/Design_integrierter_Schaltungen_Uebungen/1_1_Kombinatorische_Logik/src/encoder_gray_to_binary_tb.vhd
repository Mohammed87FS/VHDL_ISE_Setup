----------------------------------------------------------------------------------
-- Testbench: encoder_gray_to_binary
-- DiS 1 Übungen
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity encoder_gray_to_binary_tb is
end encoder_gray_to_binary_tb;

architecture Behavioral of encoder_gray_to_binary_tb is
    component encoder_gray_to_binary
    port (
        g : in  std_logic_vector(3 downto 0);
        b : out std_logic_vector(3 downto 0)
    );
    end component;

    signal g : std_logic_vector(3 downto 0);
    signal b : std_logic_vector(3 downto 0);

begin
    uut: encoder_gray_to_binary port map (g => g, b => b);

    stim_proc: process
    begin
        g <= "0000"; wait for 10 ns;  -- b = 0000
        g <= "0001"; wait for 10 ns;  -- b = 0001
        g <= "0011"; wait for 10 ns;  -- b = 0010
        g <= "0010"; wait for 10 ns;  -- b = 0011
        g <= "0110"; wait for 10 ns;  -- b = 0100
        g <= "0111"; wait for 10 ns;  -- b = 0101
        g <= "0101"; wait for 10 ns;  -- b = 0110
        g <= "0100"; wait for 10 ns;  -- b = 0111
        g <= "1100"; wait for 10 ns;  -- b = 1000
        g <= "1101"; wait for 10 ns;  -- b = 1001
        g <= "1111"; wait for 10 ns;  -- b = 1010
        g <= "1110"; wait for 10 ns;  -- b = 1011
        g <= "1010"; wait for 10 ns;  -- b = 1100
        g <= "1011"; wait for 10 ns;  -- b = 1101
        g <= "1001"; wait for 10 ns;  -- b = 1110
        g <= "1000"; wait for 10 ns;  -- b = 1111
        wait;
    end process;
end Behavioral;
