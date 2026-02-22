----------------------------------------------------------------------------------
-- Testbench: encoder_binaer_zu_dezimal
-- DiS 1 Übungen
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity encoder_binaer_zu_dezimal_tb is
end encoder_binaer_zu_dezimal_tb;

architecture Behavioral of encoder_binaer_zu_dezimal_tb is
    component encoder_binaer_zu_dezimal
    port (
        b : in  std_logic_vector(3 downto 0);
        d : out std_logic_vector(9 downto 0)
    );
    end component;

    signal b : std_logic_vector(3 downto 0);
    signal d : std_logic_vector(9 downto 0);

begin
    uut: encoder_binaer_zu_dezimal port map (b => b, d => d);

    stim_proc: process
    begin
        b <= "0000"; wait for 10 ns;  -- d(0)=1
        b <= "0001"; wait for 10 ns;  -- d(1)=1
        b <= "0010"; wait for 10 ns;  -- d(2)=1
        b <= "0011"; wait for 10 ns;  -- d(3)=1
        b <= "0100"; wait for 10 ns;  -- d(4)=1
        b <= "0101"; wait for 10 ns;  -- d(5)=1
        b <= "0110"; wait for 10 ns;  -- d(6)=1
        b <= "0111"; wait for 10 ns;  -- d(7)=1
        b <= "1000"; wait for 10 ns;  -- d(8)=1
        b <= "1001"; wait for 10 ns;  -- d(9)=1
        wait;
    end process;
end Behavioral;
