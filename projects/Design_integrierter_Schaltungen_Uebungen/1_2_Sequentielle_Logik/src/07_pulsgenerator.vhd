----------------------------------------------------------------------------------
-- 1.2.7 Pulsgenerator
-- DiS 1 Übungen - Erzeugt einen Impuls mit einstellbarer Breite
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity pulsgenerator is
generic (
    N : integer := 8  -- Breite in Takten (max 2^N)
);
port (
    clk         : in  std_logic;
    res         : in  std_logic;
    CE          : in  std_logic;
    pulse_width : in  std_logic_vector(N-1 downto 0);
    trigger     : in  std_logic;
    pulse_out   : out std_logic
);
end pulsgenerator;

architecture Behavioral of pulsgenerator is
    signal cnt    : std_logic_vector(N-1 downto 0) := (others => '0');
    signal active : std_logic := '0';
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if res = '1' then
                cnt <= (others => '0');
                active <= '0';
                pulse_out <= '0';
            elsif active = '1' then
                if cnt < pulse_width then
                    cnt <= cnt + 1;
                    pulse_out <= '1';
                else
                    active <= '0';
                    cnt <= (others => '0');
                    pulse_out <= '0';
                end if;
            elsif CE = '1' and trigger = '1' then
                active <= '1';
                cnt <= (others => '0');
                pulse_out <= '1';
            else
                pulse_out <= '0';
            end if;
        end if;
    end process;
end Behavioral;
