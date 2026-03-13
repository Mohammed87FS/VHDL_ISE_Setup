----------------------------------------------------------------------------------
-- 1.2.3 Ein-Phasen PWM
-- DiS 1 Übungen - Single-Phase PWM Generator
-- 12-bit up-counter, synchronous reset, Load latches Data at period boundary
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity PWM is
port (
    clk   : in  std_logic;
    res   : in  std_logic;
    Data  : in  std_logic_vector(11 downto 0);
    Load  : in  std_logic;
    Pulse : out std_logic
);
end PWM;

architecture Behavioral of PWM is
    signal cnt      : std_logic_vector(11 downto 0) := (others => '0');
    signal threshold : std_logic_vector(11 downto 0) := (others => '0');
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if res = '1' then
                cnt       <= (others => '0');
                threshold <= (others => '0');
                Pulse     <= '0';
            else
                -- Latch new duty cycle at start of period to keep rising edge phase constant
                if cnt = x"000" then
                    if Load = '1' then
                        threshold <= Data;
                    end if;
                end if;

                if cnt < threshold then
                    Pulse <= '1';
                else
                    Pulse <= '0';
                end if;

                cnt <= cnt + 1;
            end if;
        end if;
    end process;
end Behavioral;
