----------------------------------------------------------------------------------
-- Testbench: ein_phasen_pwm
-- DiS 1 Übungen
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ein_phasen_pwm_tb is
end ein_phasen_pwm_tb;

architecture Behavioral of ein_phasen_pwm_tb is
    component ein_phasen_pwm
    generic (N : integer := 8);
    port (
        clk        : in  std_logic;
        res        : in  std_logic;
        duty_cycle : in  std_logic_vector(7 downto 0);
        pwm_out    : out std_logic
    );
    end component;

    signal clk, res, pwm_out : std_logic;
    signal duty_cycle : std_logic_vector(7 downto 0);
    constant clk_period : time := 10 ns;

begin
    uut: ein_phasen_pwm generic map (N => 8)
        port map (clk => clk, res => res, duty_cycle => duty_cycle, pwm_out => pwm_out);

    clk_proc: process
    begin
        clk <= '0'; wait for clk_period/2;
        clk <= '1'; wait for clk_period/2;
    end process;

    stim_proc: process
    begin
        res <= '1'; duty_cycle <= "00000000"; wait for 20 ns;
        res <= '0'; duty_cycle <= "10000000"; wait for 3 us;  -- 50%
        duty_cycle <= "11000000"; wait for 3 us;  -- 75%
        duty_cycle <= "00100000"; wait for 3 us;  -- 12.5%
        wait;
    end process;
end Behavioral;
