----------------------------------------------------------------------------------
-- Company:         FH Wiener Neustadt
-- Engineer:        HFK
--
-- Create Date:     2020
-- Design Name:
-- Module Name:     RS_FF_tb
-- Project Name:
-- Target Device:
-- Tool versions:
-- Description:
--
-- VHDL Test Bench Created by ISE for module: RS_FF
--
-- Dependencies:
--
-- Revision:
-- Revision 0.01 - File Created
-- Revision 1.00 - RS_FF tested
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

entity RS_FF_tb is
end    RS_FF_tb;

architecture Behavioral of RS_FF_tb is

  -- Component Declaration for the Unit Under Test (UUT)
  component RS_FF
    port (
      clk   : in  std_logic;
      R     : in  std_logic;
      S     : in  std_logic;
      Q     : out std_logic
    );
  end component;

  -- Inputs
  signal clk  : std_logic := '0';
  signal R    : std_logic := '0';
  signal S    : std_logic := '0';

  -- Outputs
  signal Q    : std_logic;

  -- Clock period definitions
  constant clk_period : time := 20 ns;

begin

  -- Instantiate the Unit Under Test (UUT)
  uut: RS_FF
  port map (
    clk   => clk,
    R     => R,
    S     => S,
    Q     => Q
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

    S <= '1';
    wait for clk_period*1;

    S <= '0';
    wait for clk_period*5;

    R <= '1';
    wait for clk_period*1;

    R <= '0';
    wait for clk_period*2;

    S <= '1';
    wait for clk_period*3;

    R <= '1';
    wait for clk_period*3;

    R <= '0';
    wait for clk_period*3;

    S <= '0';
    wait for clk_period*3;


    wait;
  end process;

end Behavioral;


