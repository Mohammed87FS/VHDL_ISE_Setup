----------------------------------------------------------------------------------
-- Testbench: serial_in_parallel_out_register
-- DiS 1 Übungen
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity serial_in_parallel_out_register_tb is
end serial_in_parallel_out_register_tb;

architecture Behavioral of serial_in_parallel_out_register_tb is
    component serial_in_parallel_out_register
    generic (N : integer := 8);
    port (
        clk     : in  std_logic;
        res     : in  std_logic;
        CE      : in  std_logic;
        ser_in  : in  std_logic;
        par_out : out std_logic_vector(7 downto 0)
    );
    end component;

    signal clk, res, CE, ser_in : std_logic;
    signal par_out : std_logic_vector(7 downto 0);
    constant clk_period : time := 10 ns;

begin
    uut: serial_in_parallel_out_register generic map (N => 8)
        port map (clk => clk, res => res, CE => CE, ser_in => ser_in, par_out => par_out);

    clk_proc: process
    begin
        clk <= '0'; wait for clk_period/2;
        clk <= '1'; wait for clk_period/2;
    end process;

    stim_proc: process
    begin
        res <= '1'; CE <= '0'; ser_in <= '0'; wait for 20 ns;
        res <= '0'; CE <= '1';
        ser_in <= '1'; wait for 10 ns;  -- MSB first
        ser_in <= '0'; wait for 10 ns;
        ser_in <= '1'; wait for 10 ns;
        ser_in <= '0'; wait for 10 ns;
        ser_in <= '1'; wait for 10 ns;
        ser_in <= '0'; wait for 10 ns;
        ser_in <= '1'; wait for 10 ns;
        ser_in <= '0'; wait for 10 ns;  -- LSB last -> Ergebnis 10101010
        wait for 50 ns;
        wait;
    end process;
end Behavioral;
