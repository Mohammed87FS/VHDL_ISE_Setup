----------------------------------------------------------------------------------
-- Company:         FH Wiener Neustadt
-- Engineer:        HFK
--
-- Create Date:     2020
-- Design Name:
-- Module Name:     UART_Rx_tb
-- Project Name:
-- Target Device:
-- Tool versions:
-- Description:
--
-- VHDL Test Bench Created by ISE for module: UART_Rx
--
-- Dependencies:
--
-- Revision:
-- Revision 0.01 - File Created
-- Revision 1.00 - UART_Rx_ tested
-- Additional Comments:
--
-- Notes:
-- This testbench has been automatically generated using types std_logic and
-- std_logic_vector for the ports of the unit under test.  Xilinx recommends
-- that these types always be used for the top-level I/O of a design in order
-- to guarantee that the testbench will bind correctly to the post-implementation
-- simulation model.
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.STD_LOGIC_ARITH.all;
use IEEE.STD_LOGIC_UNSIGNED.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--USE ieee.numeric_std.ALL;

entity UART_Rx_tb is
end    UART_Rx_tb;

architecture Behavioral of UART_Rx_tb is

  -- Component Declaration for the Unit Under Test (UUT)
  component UART_Rx
    generic (Clk_Divisor: integer := 2604);
    port (
      clk       : in  std_logic;
      res       : in  std_logic;
      Rx        : in  std_logic;
      Data      : out std_logic_vector(7 downto 0);
      Rx_DV     : out std_logic
    );
  end component;

  -- Inputs
  signal clk    : std_logic := '0';
  signal res    : std_logic := '0';
  signal Rx     : std_logic := '1';

  -- Outputs
  signal Rx_DV  : std_logic;
  signal Data   : std_logic_vector(7 downto 0);

  -- Signals
  signal Data_Tx: std_logic_vector(7 downto 0);

  -- Clock period definitions
  constant clk_period : time := 20 ns;    -- fclk=50MHz

begin

  -- Instantiate the Unit Under Test (UUT)
  uut: UART_Rx
  generic map (Clk_Divisor => 2604)   -- 19200Baud
  port map (
    clk       => clk,
    res       => res,
    Rx        => Rx,
    Data      => Data,
    Rx_DV     => Rx_DV
  );

  -- Clock process definitions
  clk_process :process
  begin
    clk <= '0';
    wait for clk_period/2;
    clk <= '1';
    wait for clk_period/2;
  end process;

  -- Stimulus process
  stim_proc: process
  begin
    -- hold reset state for 100 ns.
    res <= '1';
    wait for 100 ns;
    res <= '0';
    wait for 20 us;

    Data_Tx <= "11011001";
    -- Start Bit
    Rx <= '0';
    wait for 52.08 us;

    -- Bit 0, LSB
    Rx <= Data_Tx(0);
    wait for 52.08 us;

    -- Bit 1
    Rx <= Data_Tx(1);
    wait for 52.08 us;

    -- Bit 2
    Rx <= Data_Tx(2);
    wait for 52.08 us;

    -- Bit 3
    Rx <= Data_Tx(3);
    wait for 52.08 us;

    -- Bit 4
    Rx <= Data_Tx(4);
    wait for 52.08 us;

    -- Bit 5
    Rx <= Data_Tx(5);
    wait for 52.08 us;

    -- Bit 6
    Rx <= Data_Tx(6);
    wait for 52.08 us;

    -- Bit 7
    Rx <= Data_Tx(7);
    wait for 52.08 us;

    -- 1 Stop Bit
    Rx <= '1';
    wait for 52.08 us;
    Rx <= '1';

    wait for 200 us;
    Data_Tx <= "00110011";
    -- Start Bit
    Rx <= '0';
    wait for 52.08 us;

    -- Bit 0, LSB
    Rx <= Data_Tx(0);
    wait for 52.08 us;

    -- Bit 1
    Rx <= Data_Tx(1);
    wait for 52.08 us;

    -- Bit 2
    Rx <= Data_Tx(2);
    wait for 52.08 us;

    -- Bit 3
    Rx <= Data_Tx(3);
    wait for 52.08 us;

    -- Bit 4
    Rx <= Data_Tx(4);
    wait for 52.08 us;

    -- Bit 5
    Rx <= Data_Tx(5);
    wait for 52.08 us;

    -- Bit 6
    Rx <= Data_Tx(6);
    wait for 52.08 us;

    -- Bit 7
    Rx <= Data_Tx(7);
    wait for 52.08 us;

    -- 1 Stop Bit
    Rx <= '1';
    wait for 52.08 us;
    Rx <= '1';

    wait;
  end process;

end Behavioral;


