----------------------------------------------------------------------------------
-- 1.2.4 Drei-Phasen PWM
-- DiS 1 Übungen - Three-Phase PWM (120° versetzt)
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity drei_phasen_pwm is
generic (
    N : integer := 8
);
port (
    clk        : in  std_logic;
    res        : in  std_logic;
    duty_cycle : in  std_logic_vector(N-1 downto 0);
    pwm_a      : out std_logic;
    pwm_b      : out std_logic;
    pwm_c      : out std_logic
);
end drei_phasen_pwm;

architecture Behavioral of drei_phasen_pwm is
    constant OFFSET_B : integer := 85;   -- 256/3 für 120° Phasenverschiebung
    constant OFFSET_C : integer := 170;  -- 2*256/3 für 240°
    signal cnt : std_logic_vector(N-1 downto 0) := (others => '0');
    signal phase_b, phase_c : std_logic_vector(N downto 0);
begin
    phase_b <= ('0' & cnt) + OFFSET_B;
    phase_c <= ('0' & cnt) + OFFSET_C;

    process(clk)
    begin
        if rising_edge(clk) then
            if res = '1' then
                cnt <= (others => '0');
                pwm_a <= '0'; pwm_b <= '0'; pwm_c <= '0';
            else
                pwm_a <= '1' when cnt < duty_cycle else '0';
                pwm_b <= '1' when phase_b(N-1 downto 0) < duty_cycle else '0';
                pwm_c <= '1' when phase_c(N-1 downto 0) < duty_cycle else '0';
                cnt <= cnt + 1;
            end if;
        end if;
    end process;
end Behavioral;
