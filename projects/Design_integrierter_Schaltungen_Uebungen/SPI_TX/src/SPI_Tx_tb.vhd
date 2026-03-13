----------------------------------------------------------------------------------
-- Testbench: SPI_Tx (16-bit SPI Transmitter)
-- DiS Übungen
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity SPI_Tx_tb is
end SPI_Tx_tb;

architecture Behavioral of SPI_Tx_tb is
    component SPI_Tx
    port(
        clk        : in  STD_LOGIC;
        res        : in  STD_LOGIC;
        Data       : in  STD_LOGIC_VECTOR(15 downto 0);
        Start_Conv : in  STD_LOGIC;
        SPI_Ready  : out STD_LOGIC;
        SPI_CS     : out STD_LOGIC;
        SPI_CLK    : out STD_LOGIC;
        SPI_SDO    : out STD_LOGIC
    );
    end component;

    signal clk        : STD_LOGIC := '0';
    signal res        : STD_LOGIC := '0';
    signal Data       : STD_LOGIC_VECTOR(15 downto 0) := (others => '0');
    signal Start_Conv : STD_LOGIC := '0';
    signal SPI_Ready  : STD_LOGIC;
    signal SPI_CS     : STD_LOGIC;
    signal SPI_CLK    : STD_LOGIC;
    signal SPI_SDO    : STD_LOGIC;

    constant clk_period : time := 10 ns;

begin
    uut: SPI_Tx
        port map (
            clk        => clk,
            res        => res,
            Data       => Data,
            Start_Conv => Start_Conv,
            SPI_Ready  => SPI_Ready,
            SPI_CS     => SPI_CS,
            SPI_CLK    => SPI_CLK,
            SPI_SDO    => SPI_SDO
        );

    clk_proc: process
    begin
        clk <= '0'; wait for clk_period/2;
        clk <= '1'; wait for clk_period/2;
    end process;

    stim_proc: process
    begin
        -- Reset
        res <= '1'; wait for 20 ns;
        res <= '0'; wait for 20 ns;

        -- Send 0xABCD = 1010 1011 1100 1101
        Data       <= x"ABCD";
        Start_Conv <= '1'; wait for clk_period;
        Start_Conv <= '0';

        -- Wait until transmission done (SPI_Ready goes high again)
        wait until SPI_Ready = '1';
        wait for 50 ns;

        -- Send a second value 0x1234
        Data       <= x"1234";
        Start_Conv <= '1'; wait for clk_period;
        Start_Conv <= '0';

        wait until SPI_Ready = '1';
        wait for 50 ns;

        wait;
    end process;

end Behavioral;
