----------------------------------------------------------------------------------
-- Testbench: encoder_binary_to_gray
-- DiS 1 Übungen
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity encoder_binary_to_gray_tb is
end encoder_binary_to_gray_tb;

architecture Behavioral of encoder_binary_to_gray_tb is
    component encoder_binary_to_gray
    port (
        b : in  std_logic_vector(3 downto 0);
        g : out std_logic_vector(3 downto 0)
    );
    end component;

    signal b : std_logic_vector(3 downto 0);
    signal g : std_logic_vector(3 downto 0);

begin
    uut: encoder_binary_to_gray port map (b => b, g => g);

    stim_proc: process
    begin
        b <= "0000"; wait for 10 ns;  -- g = 0000
        b <= "0001"; wait for 10 ns;  -- g = 0001
        b <= "0010"; wait for 10 ns;  -- g = 0011
        b <= "0011"; wait for 10 ns;  -- g = 0010
        b <= "0100"; wait for 10 ns;  -- g = 0110
        b <= "0101"; wait for 10 ns;  -- g = 0111
        b <= "0110"; wait for 10 ns;  -- g = 0101
        b <= "0111"; wait for 10 ns;  -- g = 0100
        b <= "1000"; wait for 10 ns;  -- g = 1100
        b <= "1001"; wait for 10 ns;  -- g = 1101
        b <= "1010"; wait for 10 ns;  -- g = 1111
        b <= "1011"; wait for 10 ns;  -- g = 1110
        b <= "1100"; wait for 10 ns;  -- g = 1010
        b <= "1101"; wait for 10 ns;  -- g = 1011
        b <= "1110"; wait for 10 ns;  -- g = 1001
        b <= "1111"; wait for 10 ns;  -- g = 1000
        wait;
    end process;
end Behavioral;
