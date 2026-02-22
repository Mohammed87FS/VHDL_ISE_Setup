----------------------------------------------------------------------------------
-- Company:         FH Wiener Neustadt
-- Engineer:        HFK
--
-- Create Date:     2020
-- Design Name:
-- Module Name:     UART_Tx
-- Project Name:
-- Target Devices:
-- Tool versions:
--
-- Description:
-- UART Tx Module, 8 Data Bits, no parity, 2 Stop Bit
-- Transmitter with own prescaler.
-- BaudRate setable via Generic Constant for Prescaler.
--   Clk_Divisor = fclk / BaudRate;
--
-- fclk = 50MHz, BaudRate = 115200, Clk_Divisor = 434
-- fclk = 50MHz, BaudRate =  57600, Clk_Divisor = 868
-- fclk = 50MHz, BaudRate =  38400, Clk_Divisor = 1302
-- fclk = 50MHz, BaudRate =  28800, Clk_Divisor = 1736
-- fclk = 50MHz, BaudRate =  19200, Clk_Divisor = 2604
-- fclk = 50MHz, BaudRate =   9600, Clk_Divisor = 5208
-- fclk = 50MHz, BaudRate =   4800, Clk_Divisor = 10417
-- fclk = 50MHz, BaudRate =   2400, Clk_Divisor = 20833
--
-- fclk =  8MHz, BaudRate =  19200, Clk_Divisor = 417
-- fclk =  8MHz, BaudRate =   9600, Clk_Divisor = 833
--
-- Dependencies:    none
--
-- Revision:
-- Revision 0.01 - File Created
-- Revision 1.00 - UART Tx tested
-- Additional Comments:
--
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.STD_LOGIC_ARITH.all;
use IEEE.STD_LOGIC_UNSIGNED.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.all;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity UART_Tx is
  generic (Clk_Divisor: integer := 2604);
  port (
    clk         : in  std_logic;
    res         : in  std_logic;
    Data        : in  std_logic_vector(7 downto 0);
    Start_Tx    : in  std_logic;
    Tx_ready    : out std_logic;
    Tx          : out std_logic
  );
end UART_Tx;

architecture Behavioral of UART_Tx is
  type   state_type is (idle, work);
  signal state : state_type;
  signal shift_reg : std_logic_vector(8 downto 0) := (others =>'1');
  signal cnt : integer range 0 to 15;
  signal pre_scaler_cnt : integer range 0 to (Clk_Divisor-1);
  signal pre_scaler_TC : std_logic := '0';


begin
  Tx <= shift_reg(0);

  UART_Transmitter: process(clk)
  begin
    if rising_edge(clk) then
      if res = '1' then
        state <= idle;
        shift_reg <= (others =>'1');
        Tx_ready  <= '1';
      else
        case state is

          when idle =>
            if Start_Tx = '1' then
              shift_reg <= data & '0';
              state <= work;
              cnt <= 0;
              Tx_ready <= '0';
            end if;

          when work =>
            if pre_scaler_TC = '1' then
              shift_reg <= '1' & shift_reg(8 downto 1);
              if cnt = 10 then
                state <= idle;
                Tx_ready <= '1';
              else
                cnt <= cnt + 1;
              end if;
            end if;

          when others =>
             state <= idle;

        end case; -- state
      end if; -- res
    end if; -- rising_edge
  end process; -- UART_Transmitter


  pre_scaler: process(clk)
  begin
    if rising_edge(clk) then
      if state = idle then
        pre_scaler_cnt <= Clk_Divisor - 2;
        pre_scaler_TC <= '0';
      else
        if pre_scaler_cnt = 0 then
          pre_scaler_cnt <= Clk_Divisor - 1;
          pre_scaler_TC <= '1';
        else
          pre_scaler_cnt <= pre_scaler_cnt - 1;
          pre_scaler_TC <= '0';
        end if;
      end if;
    end if;
  end process;


end Behavioral;


