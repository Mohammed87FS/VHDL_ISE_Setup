----------------------------------------------------------------------------------
-- 1.2.3 Ein-Phasen PWM
-- DiS 1 Übungen - Single-Phase PWM Generator
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity ein_phasen_pwm is
generic (
    N : integer := 8  -- Auflösung (2^N Schritte)
);
port (
    clk        : in  std_logic;
    res        : in  std_logic;
    duty_cycle : in  std_logic_vector(N-1 downto 0);
    pwm_out    : out std_logic
);
end ein_phasen_pwm;

architecture Behavioral of ein_phasen_pwm is
    signal cnt : std_logic_vector(N-1 downto 0) := (others => '0');
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if res = '1' then
                cnt <= (others => '0');
                pwm_out <= '0';
            else
                if cnt < duty_cycle then
                    pwm_out <= '1';
                else
                    pwm_out <= '0';
                end if;
                cnt <= cnt + 1;
            end if;
        end if;
    end process;
end Behavioral;
