----------------------------------------------------------------------------------
-- Testbench: up_counter
-- DiS 1 Übungen
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity up_counter_tb is
end up_counter_tb;

architecture Behavioral of up_counter_tb is
    component up_counter
    port (
        clk : in  std_logic;
        res : in  std_logic;
        CE  : in  std_logic;
        Q   : out std_logic_vector(3 downto 0);
        TC  : out std_logic
    );
    end component;

    signal clk, res, CE, TC : std_logic;
    signal Q : std_logic_vector(3 downto 0);
    constant clk_period : time := 10 ns;

begin
    uut: up_counter port map (clk => clk, res => res, CE => CE, Q => Q, TC => TC);

    clk_proc: process
    begin
        clk <= '0'; wait for clk_period/2;
        clk <= '1'; wait for clk_period/2;
    end process;

    stim_proc: process
    begin
        res <= '1'; CE <= '0'; wait for 20 ns;
        res <= '0'; CE <= '1'; wait for 200 ns;
        wait;
    end process;
end Behavioral;
