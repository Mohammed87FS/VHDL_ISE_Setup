----------------------------------------------------------------------------------
-- Testbench: pulsgenerator
-- DiS 1 Übungen
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity pulsgenerator_tb is
end pulsgenerator_tb;

architecture Behavioral of pulsgenerator_tb is
    component pulsgenerator
    generic (N : integer := 8);
    port (
        clk         : in  std_logic;
        res         : in  std_logic;
        CE          : in  std_logic;
        pulse_width : in  std_logic_vector(7 downto 0);
        trigger     : in  std_logic;
        pulse_out   : out std_logic
    );
    end component;

    signal clk, res, CE, trigger, pulse_out : std_logic;
    signal pulse_width : std_logic_vector(7 downto 0);
    constant clk_period : time := 10 ns;

begin
    uut: pulsgenerator generic map (N => 8)
        port map (clk => clk, res => res, CE => CE, pulse_width => pulse_width,
                  trigger => trigger, pulse_out => pulse_out);

    clk_proc: process
    begin
        clk <= '0'; wait for clk_period/2;
        clk <= '1'; wait for clk_period/2;
    end process;

    stim_proc: process
    begin
        res <= '1'; CE <= '0'; trigger <= '0'; pulse_width <= "00000101"; wait for 20 ns;
        res <= '0'; CE <= '1';
        wait for 50 ns;
        trigger <= '1'; wait for 20 ns;
        trigger <= '0'; wait for 200 ns;
        trigger <= '1'; wait for 20 ns;
        trigger <= '0'; wait for 200 ns;
        wait;
    end process;
end Behavioral;
