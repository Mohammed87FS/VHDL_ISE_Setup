----------------------------------------------------------------------------------
-- 1.2.2 Universal Counter
-- DiS 1 Übungen - 4-Bit Auf-/Abwärtszähler mit Load
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity universal_counter is
port (
    clk     : in  std_logic;
    res     : in  std_logic;
    CE      : in  std_logic;
    load    : in  std_logic;
    up_down : in  std_logic;  -- '1' = up, '0' = down
    D       : in  std_logic_vector(3 downto 0);
    Q       : out std_logic_vector(3 downto 0);
    TC      : out std_logic
);
end universal_counter;

architecture Behavioral of universal_counter is
    signal cnt : std_logic_vector(3 downto 0) := "0000";
begin
    Q <= cnt;
    TC <= '1' when (cnt = "1111" and up_down = '1' and CE = '1') or
                   (cnt = "0000" and up_down = '0' and CE = '1') else '0';

    process(clk)
    begin
        if rising_edge(clk) then
            if res = '1' then
                cnt <= "0000";
            elsif CE = '1' then
                if load = '1' then
                    cnt <= D;
                elsif up_down = '1' then
                    cnt <= cnt + 1;
                else
                    cnt <= cnt - 1;
                end if;
            end if;
        end if;
    end process;
end Behavioral;
