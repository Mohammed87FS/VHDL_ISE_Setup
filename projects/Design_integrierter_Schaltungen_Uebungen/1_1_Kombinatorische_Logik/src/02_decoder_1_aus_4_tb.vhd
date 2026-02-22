----------------------------------------------------------------------------------
-- Testbench: decoder_1_aus_4
-- DiS 1 Übungen
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decoder_1_aus_4_tb is
end decoder_1_aus_4_tb;

architecture Behavioral of decoder_1_aus_4_tb is
    component decoder_1_aus_4
    port (
        a : in  std_logic_vector(1 downto 0);
        y : out std_logic_vector(3 downto 0)
    );
    end component;

    signal a : std_logic_vector(1 downto 0);
    signal y : std_logic_vector(3 downto 0);

begin
    uut: decoder_1_aus_4 port map (a => a, y => y);

    stim_proc: process
    begin
        a <= "00"; wait for 10 ns;  -- y = 0001
        a <= "01"; wait for 10 ns;  -- y = 0010
        a <= "10"; wait for 10 ns;  -- y = 0100
        a <= "11"; wait for 10 ns;  -- y = 1000
        wait;
    end process;
end Behavioral;
