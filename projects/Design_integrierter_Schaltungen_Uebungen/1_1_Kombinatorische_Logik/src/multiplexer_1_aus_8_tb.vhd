----------------------------------------------------------------------------------
-- Testbench: multiplexer_1_aus_8
-- DiS 1 Übungen
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity multiplexer_1_aus_8_tb is
end multiplexer_1_aus_8_tb;

architecture Behavioral of multiplexer_1_aus_8_tb is
    component multiplexer_1_aus_8
    port (
        EN : in  std_logic;
        a  : in  std_logic_vector(2 downto 0);
        d  : in  std_logic_vector(7 downto 0);
        y  : out std_logic
    );
    end component;

    signal EN : std_logic;
    signal a  : std_logic_vector(2 downto 0);
    signal d  : std_logic_vector(7 downto 0);
    signal y  : std_logic;

begin
    uut: multiplexer_1_aus_8 port map (EN => EN, a => a, d => d, y => y);

    stim_proc: process
    begin
        EN <= '0'; a <= "000"; d <= "10101010"; wait for 10 ns;  -- y = 0
        EN <= '1'; a <= "000"; d <= "10101010"; wait for 10 ns;  -- y = d(0)=0
        EN <= '1'; a <= "001"; d <= "10101010"; wait for 10 ns;  -- y = d(1)=1
        EN <= '1'; a <= "010"; d <= "10101010"; wait for 10 ns;  -- y = d(2)=0
        EN <= '1'; a <= "011"; d <= "10101010"; wait for 10 ns;  -- y = d(3)=1
        EN <= '1'; a <= "100"; d <= "10101010"; wait for 10 ns;  -- y = d(4)=0
        EN <= '1'; a <= "101"; d <= "10101010"; wait for 10 ns;  -- y = d(5)=1
        EN <= '1'; a <= "110"; d <= "10101010"; wait for 10 ns;  -- y = d(6)=0
        EN <= '1'; a <= "111"; d <= "10101010"; wait for 10 ns;  -- y = d(7)=1
        wait;
    end process;
end Behavioral;
