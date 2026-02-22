----------------------------------------------------------------------------------
-- Company:         FH Wiener Neustadt
-- Engineer:        HFK
--
-- Create Date:     2025
-- Design Name:
-- Module Name:     pre_scaler_tb.vhd
-- Project Name:
-- Target Device:
-- Tool versions:
-- Description:
--
-- VHDL Test Bench Created by ISE for module: pre_scaler
--
-- Dependencies:
--
-- Revision:
-- Revision 0.01 - File Created
-- Revision 1.00 - pre_scaler tested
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
--use IEEE.NUMERIC_STD.all;

entity pre_scaler_tb is
end pre_scaler_tb;

architecture Behavioral of pre_scaler_tb is

  -- Component Declaration for the Unit Under Test (UUT)
  component pre_scaler
  generic (Divider: integer := 1000);
  port(
    clk   : in  std_logic;
    res   : in  std_logic;
    CE    : in  std_logic;
    TC    : out std_logic
  );
  end component;

  -- Inputs
  signal clk : std_logic := '0';
  signal res : std_logic := '0';
  signal CE  : std_logic := '0';

  -- Outputs
   signal TC : std_logic;

  -- Clock period definitions
  constant clk_period : time := 10 ns;

begin

  -- Instantiate the Unit Under Test (UUT)
  uut: pre_scaler
  generic map (Divider => 5)
  port map (
    clk   => clk,
    res   => res,
    CE    => CE,
    TC    => TC
  );

  -- Clock process definitions
  clk_process: process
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
    wait for 100 ns;
    res <= '1';
    wait for clk_period;
    res <= '0';
    wait for clk_period;

    CE <= '1';
    wait for clk_period*5;
    CE <= '0';
    wait for clk_period;
    CE <= '1';

    wait;
   end process;

end Behavioral;


