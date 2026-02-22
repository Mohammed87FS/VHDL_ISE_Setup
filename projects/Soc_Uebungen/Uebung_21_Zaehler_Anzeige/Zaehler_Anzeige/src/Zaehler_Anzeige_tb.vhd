library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Zaehler_Anzeige_tb is
end Zaehler_Anzeige_tb;

architecture Behavioral of Zaehler_Anzeige_tb is

    component Zaehler_Anzeige
        port (
            clk : in  std_logic;
            CE  : in  std_logic;
            LED : out std_logic_vector(6 downto 0)
        );
    end component;

    signal clk : std_logic := '0';
    signal CE  : std_logic := '1';
    signal LED : std_logic_vector(6 downto 0);

    constant clk_period : time := 125 ns;  -- 8 MHz

begin

    uut: Zaehler_Anzeige
        port map (
            clk => clk,
            CE  => CE,
            LED => LED
        );

    clk_process: process
    begin
        clk <= '0';
        wait for clk_period/2;
        clk <= '1';
        wait for clk_period/2;
    end process;

    stim_proc: process
    begin
        CE <= '1';
        wait for 200 ms;
        wait;
    end process;

end Behavioral;