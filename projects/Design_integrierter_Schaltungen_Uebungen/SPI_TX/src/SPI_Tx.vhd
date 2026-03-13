----------------------------------------------------------------------------------
-- SPI Transmitter (16-bit, MSB first, CPOL=0 CPHA=0)
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity SPI_Tx is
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
end SPI_Tx;

architecture Behavioral of SPI_Tx is
    type state_type is (idle, transmit);
    signal state     : state_type;
    signal shift_reg : STD_LOGIC_VECTOR(15 downto 0);
    signal bit_cnt   : integer range 0 to 15;
    signal clk_tog   : STD_LOGIC;

begin

    SPI: process(clk)
    begin
        if rising_edge(clk) then
            if res = '1' then
                state     <= idle;
                SPI_CS    <= '1';
                SPI_CLK   <= '0';
                SPI_SDO   <= '0';
                SPI_Ready <= '1';
                clk_tog   <= '0';
                bit_cnt   <= 0;
            else
                case state is

                    when idle =>
                        SPI_CS    <= '1';
                        SPI_CLK   <= '0';
                        SPI_Ready <= '1';
                        clk_tog   <= '0';
                        if Start_Conv = '1' then
                            shift_reg <= Data;
                            state     <= transmit;
                            SPI_Ready <= '0';
                            SPI_CS    <= '0';
                            bit_cnt   <= 0;
                        end if;

                    when transmit =>
                        clk_tog <= not clk_tog;
                        SPI_CLK <= clk_tog;
                        if clk_tog = '0' then
                            SPI_SDO   <= shift_reg(15);
                            shift_reg <= shift_reg(14 downto 0) & '0';
                            if bit_cnt = 15 then
                                state   <= idle;
                                SPI_CS  <= '1';
                            else
                                bit_cnt <= bit_cnt + 1;
                            end if;
                        end if;

                end case;
            end if;
        end if;
    end process;

end Behavioral;
