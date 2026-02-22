----------------------------------------------------------------------------------
-- Testbench: demultiplexer_1_zu_4
-- DiS 1 Übungen
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity demultiplexer_1_zu_4_tb is
end demultiplexer_1_zu_4_tb;

architecture Behavioral of demultiplexer_1_zu_4_tb is
    component demultiplexer_1_zu_4
    port (
        d  : in  std_logic;
        EN : in  std_logic;
        a  : in  std_logic_vector(1 downto 0);
        y  : out std_logic_vector(3 downto 0)
    );
    end component;

    signal d  : std_logic;
    signal EN : std_logic;
    signal a  : std_logic_vector(1 downto 0);
    signal y  : std_logic_vector(3 downto 0);

begin
    uut: demultiplexer_1_zu_4 port map (d => d, EN => EN, a => a, y => y);

    stim_proc: process
    begin
        EN <= '0'; a <= "00"; d <= '1'; wait for 10 ns;  -- y = 0000
        EN <= '1'; a <= "00"; d <= '1'; wait for 10 ns;  -- y = 0001
        EN <= '1'; a <= "01"; d <= '1'; wait for 10 ns;  -- y = 0010
        EN <= '1'; a <= "10"; d <= '1'; wait for 10 ns;  -- y = 0100
        EN <= '1'; a <= "11"; d <= '1'; wait for 10 ns;  -- y = 1000
        EN <= '1'; a <= "00"; d <= '0'; wait for 10 ns;  -- y = 0000
        wait;
    end process;
end Behavioral;
