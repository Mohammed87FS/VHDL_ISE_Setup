----------------------------------------------------------------------------------
-- Testbench: addierer
-- DiS 1 Übungen
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity addierer_tb is
end addierer_tb;

architecture Behavioral of addierer_tb is
    component addierer
    port (
        A   : in  std_logic_vector(3 downto 0);
        B   : in  std_logic_vector(3 downto 0);
        Cin : in  std_logic;
        Y   : out std_logic_vector(3 downto 0);
        Cout: out std_logic
    );
    end component;

    signal A, B, Y : std_logic_vector(3 downto 0);
    signal Cin, Cout : std_logic;

begin
    uut: addierer port map (A => A, B => B, Cin => Cin, Y => Y, Cout => Cout);

    stim_proc: process
    begin
        A <= "0000"; B <= "0000"; Cin <= '0'; wait for 10 ns;  -- 0+0+0 = 0
        A <= "0001"; B <= "0001"; Cin <= '0'; wait for 10 ns;  -- 1+1 = 2
        A <= "1111"; B <= "0001"; Cin <= '0'; wait for 10 ns;  -- 15+1 = 0, Cout=1
        A <= "0111"; B <= "0111"; Cin <= '0'; wait for 10 ns;  -- 7+7 = 14
        A <= "1000"; B <= "1000"; Cin <= '0'; wait for 10 ns;  -- 8+8 = 0, Cout=1
        A <= "0101"; B <= "1010"; Cin <= '1'; wait for 10 ns;  -- 5+10+1 = 0, Cout=1
        wait;
    end process;
end Behavioral;
