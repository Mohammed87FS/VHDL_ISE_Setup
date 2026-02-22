----------------------------------------------------------------------------------
-- 1.2.1 Up Counter
-- DiS 1 Übungen - 4-Bit Aufwärtszähler
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity up_counter is
port (
    clk : in  std_logic;
    res : in  std_logic;
    CE  : in  std_logic;
    Q   : out std_logic_vector(3 downto 0);
    TC  : out std_logic
);
end up_counter;

architecture Behavioral of up_counter is
    signal cnt : std_logic_vector(3 downto 0) := "0000";
begin
    TC <= '1' when (cnt = "1111") and (CE = '1') else '0';
    Q  <= cnt;

    process(clk)
    begin
        if rising_edge(clk) then
            if res = '1' then
                cnt <= "0000";
            elsif CE = '1' then
                cnt <= cnt + 1;
            end if;
        end if;
    end process;
end Behavioral;
