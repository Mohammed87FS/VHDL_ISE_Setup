----------------------------------------------------------------------------------
-- Testbench: load_able_shiftregister
-- DiS 1 Übungen
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity load_able_shiftregister_tb is
end load_able_shiftregister_tb;

architecture Behavioral of load_able_shiftregister_tb is
    component load_able_shiftregister
    generic (N : integer := 8);
    port (
        clk       : in  std_logic;
        res       : in  std_logic;
        load      : in  std_logic;
        shift     : in  std_logic;
        shift_in  : in  std_logic;
        load_data : in  std_logic_vector(7 downto 0);
        data_out  : out std_logic_vector(7 downto 0)
    );
    end component;

    signal clk, res, load, shift, shift_in : std_logic;
    signal load_data, data_out : std_logic_vector(7 downto 0);
    constant clk_period : time := 10 ns;

begin
    uut: load_able_shiftregister generic map (N => 8)
        port map (clk => clk, res => res, load => load, shift => shift,
                  shift_in => shift_in, load_data => load_data, data_out => data_out);

    clk_proc: process
    begin
        clk <= '0'; wait for clk_period/2;
        clk <= '1'; wait for clk_period/2;
    end process;

    stim_proc: process
    begin
        res <= '1'; load <= '0'; shift <= '0'; wait for 20 ns;
        res <= '0'; load <= '1'; load_data <= "10101010"; wait for 20 ns;
        load <= '0'; shift <= '1'; shift_in <= '1'; wait for 80 ns;
        shift_in <= '0'; wait for 80 ns;
        wait;
    end process;
end Behavioral;
