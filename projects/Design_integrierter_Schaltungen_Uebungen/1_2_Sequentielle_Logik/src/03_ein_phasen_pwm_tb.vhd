----------------------------------------------------------------------------------
-- Testbench: PWM (Ein-Phasen, 12-bit)
-- DiS 1 Übungen
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ein_phasen_pwm_tb is
end ein_phasen_pwm_tb;

architecture Behavioral of ein_phasen_pwm_tb is
    component PWM
    port (
        clk   : in  std_logic;
        res   : in  std_logic;
        Data  : in  std_logic_vector(11 downto 0);
        Load  : in  std_logic;
        Pulse : out std_logic
    );
    end component;

    signal clk   : std_logic := '0';
    signal res   : std_logic := '0';
    signal Load  : std_logic := '0';
    signal Data  : std_logic_vector(11 downto 0) := (others => '0');
    signal Pulse : std_logic;
    constant clk_period : time := 10 ns;

begin
    uut: PWM
        port map (clk => clk, res => res, Data => Data, Load => Load, Pulse => Pulse);

    clk_proc: process
    begin
        clk <= '0'; wait for clk_period/2;
        clk <= '1'; wait for clk_period/2;
    end process;

    stim_proc: process
    begin
        -- Reset
        res <= '1'; wait for 20 ns;
        res <= '0';

        -- 50% duty cycle: 4096/2 = 2048 = x800
        Data <= x"800"; Load <= '1'; wait for clk_period;
        Load <= '0'; wait for 50 us;

        -- 75% duty cycle: 4096*3/4 = 3072 = xC00
        Data <= x"C00"; Load <= '1'; wait for clk_period;
        Load <= '0'; wait for 50 us;

        -- 12.5% duty cycle: 4096/8 = 512 = x200
        Data <= x"200"; Load <= '1'; wait for clk_period;
        Load <= '0'; wait for 50 us;

        wait;
    end process;
end Behavioral;
