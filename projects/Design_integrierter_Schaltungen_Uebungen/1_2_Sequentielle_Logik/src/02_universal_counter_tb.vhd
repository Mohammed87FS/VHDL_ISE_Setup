----------------------------------------------------------------------------------
-- Testbench: universal_counter
-- DiS 1 Übungen
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity universal_counter_tb is
end universal_counter_tb;

architecture Behavioral of universal_counter_tb is
    component universal_counter
    port (
        clk     : in  std_logic;
        res     : in  std_logic;
        CE      : in  std_logic;
        load    : in  std_logic;
        up_down : in  std_logic;
        D       : in  std_logic_vector(3 downto 0);
        Q       : out std_logic_vector(3 downto 0);
        TC      : out std_logic
    );
    end component;

    signal clk, res, CE, load, up_down, TC : std_logic;
    signal D, Q : std_logic_vector(3 downto 0);
    constant clk_period : time := 10 ns;

begin
    uut: universal_counter port map (clk => clk, res => res, CE => CE, load => load,
                                    up_down => up_down, D => D, Q => Q, TC => TC);

    clk_proc: process
    begin
        clk <= '0'; wait for clk_period/2;
        clk <= '1'; wait for clk_period/2;
    end process;

    stim_proc: process
    begin
        res <= '1'; CE <= '0'; load <= '0'; wait for 20 ns;
        res <= '0'; CE <= '1'; load <= '1'; D <= "0101"; up_down <= '1'; wait for 20 ns;
        load <= '0'; wait for 80 ns;
        up_down <= '0'; wait for 80 ns;
        wait;
    end process;
end Behavioral;
