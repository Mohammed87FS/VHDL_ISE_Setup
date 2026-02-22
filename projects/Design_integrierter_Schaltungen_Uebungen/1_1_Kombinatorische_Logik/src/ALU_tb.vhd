----------------------------------------------------------------------------------
-- Testbench: ALU
-- DiS 1 Übungen
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ALU_tb is
end ALU_tb;

architecture Behavioral of ALU_tb is
    component ALU
    port (
        A   : in  std_logic_vector(3 downto 0);
        B   : in  std_logic_vector(3 downto 0);
        Cin : in  std_logic;
        S   : in  std_logic_vector(2 downto 0);
        Y   : out std_logic_vector(3 downto 0);
        Cout: out std_logic
    );
    end component;

    signal A, B, Y : std_logic_vector(3 downto 0);
    signal Cin, Cout : std_logic;
    signal S : std_logic_vector(2 downto 0);

begin
    uut: ALU port map (A => A, B => B, Cin => Cin, S => S, Y => Y, Cout => Cout);

    stim_proc: process
    begin
        A <= "1010"; B <= "0011"; Cin <= '0';
        S <= "000"; wait for 10 ns;  -- not A = 0101
        S <= "001"; wait for 10 ns;  -- A or B = 1011
        S <= "010"; wait for 10 ns;  -- A and B = 0010
        S <= "011"; wait for 10 ns;  -- A xor B = 1001
        S <= "100"; wait for 10 ns;  -- A+B = 1101
        S <= "101"; wait for 10 ns;  -- A-B = 0111
        S <= "110"; wait for 10 ns;  -- shift left A = 0100
        S <= "111"; wait for 10 ns;  -- shift right A = 0101
        wait;
    end process;
end Behavioral;
