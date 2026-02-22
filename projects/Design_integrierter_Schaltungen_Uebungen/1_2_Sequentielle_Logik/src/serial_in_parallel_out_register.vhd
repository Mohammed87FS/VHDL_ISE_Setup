----------------------------------------------------------------------------------
-- 1.2.6 Serial-In Parallel-Out Register (SIPO)
-- DiS 1 Übungen - Seriell-Parallel-Wandler
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity serial_in_parallel_out_register is
generic (
    N : integer := 8
);
port (
    clk     : in  std_logic;
    res     : in  std_logic;
    CE      : in  std_logic;
    ser_in  : in  std_logic;
    par_out : out std_logic_vector(N-1 downto 0)
);
end serial_in_parallel_out_register;

architecture Behavioral of serial_in_parallel_out_register is
    signal reg : std_logic_vector(N-1 downto 0) := (others => '0');
begin
    par_out <= reg;

    process(clk)
    begin
        if rising_edge(clk) then
            if res = '1' then
                reg <= (others => '0');
            elsif CE = '1' then
                reg <= ser_in & reg(N-1 downto 1);
            end if;
        end if;
    end process;
end Behavioral;
