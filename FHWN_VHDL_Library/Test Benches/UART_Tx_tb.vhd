----------------------------------------------------------------------------------
-- Company:         FH Wiener Neustadt
-- Engineer:        HFK
--
-- Create Date:     2020
-- Design Name:
-- Module Name:     UART_Tx_tb
-- Project Name:
-- Target Device:
-- Tool versions:
-- Description:
--
-- VHDL Test Bench Created by ISE for module: UART_Tx
--
-- Dependencies:
--
-- Revision:
-- Revision 0.01 - File Created
-- Revision 1.00 - UART_Tx tested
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

entity UART_Tx_tb is
end    UART_Tx_tb;

architecture Behavioral of UART_Tx_tb is

  -- Component Declaration for the Unit Under Test (UUT)
  component UART_Tx
    generic (Clk_Divisor: integer := 2604);
    port (
      clk         : in  std_logic;
      res         : in  std_logic;
      Data        : in  std_logic_vector(7 downto 0);
      Start_Tx    : in  std_logic;
      Tx_ready    : out std_logic;
      Tx          : out std_logic
    );
  end component;

  -- Inputs
  signal clk        : std_logic := '0';
  signal res        : std_logic := '0';
  signal Data       : std_logic_vector(7 downto 0) := (others => '0');
  signal Start_Tx   : std_logic := '0';

  -- Outputs
  signal Tx_ready   : std_logic;
  signal Tx         : std_logic;

  -- Clock period definitions
  constant clk_period : time := 20 ns;    -- fclk=50MHz

begin

  -- Instantiate the Unit Under Test (UUT)
  uut: UART_Tx
  generic map (Clk_Divisor => 2604)   -- 19200Baud
  port map (
    clk         => clk,
    res         => res,
    Data        => Data,
    Start_Tx    => Start_Tx,
    Tx_ready    => Tx_ready,
    Tx          => Tx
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
    wait for clk_period*1000;

    -- insert stimulus here
    Data <= "10011011";
    Start_Tx <= '1';
    wait for clk_period*1;
    Start_Tx <= '0';
    wait for clk_period*50000;

    Data <= "01010101";
    Start_Tx <= '1';
    wait for clk_period*1;
    Start_Tx <= '0';
    wait for clk_period*1;

    wait;
  end process;

end Behavioral;


