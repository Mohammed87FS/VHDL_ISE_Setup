----------------------------------------------------------------------------------
-- 1.2.5 Load-able Shift Register
-- DiS 1 Übungen - 8-Bit Schieberegister mit parallelem Load
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity load_able_shiftregister is
generic (
    N : integer := 8
);
port (
    clk       : in  std_logic;
    res       : in  std_logic;
    load      : in  std_logic;
    shift     : in  std_logic;
    shift_in  : in  std_logic;
    load_data : in  std_logic_vector(N-1 downto 0);
    data_out  : out std_logic_vector(N-1 downto 0)
);
end load_able_shiftregister;

architecture Behavioral of load_able_shiftregister is
    signal reg : std_logic_vector(N-1 downto 0) := (others => '0');
begin
    data_out <= reg;

    process(clk)
    begin
        if rising_edge(clk) then
            if res = '1' then
                reg <= (others => '0');
            elsif load = '1' then
                reg <= load_data;
            elsif shift = '1' then
                reg <= shift_in & reg(N-1 downto 1);
            end if;
        end if;
    end process;
end Behavioral;
