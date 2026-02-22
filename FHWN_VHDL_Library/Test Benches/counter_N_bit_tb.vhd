----------------------------------------------------------------------------------
-- Company:         FH Wiener Neustadt
-- Engineer:        HFK
--
-- Create Date:     2025
-- Design Name:
-- Module Name:     counter_N_bit_tb
-- Project Name:
-- Target Device:
-- Tool versions:
-- Description:
--
-- VHDL Test Bench Created by ISE for module: counter_N_bit
--
-- Dependencies:
--
-- Revision:
-- Revision 0.01 - File Created
-- Revision 1.00 - counter_N_bit tested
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

entity counter_N_bit_tb is
end    counter_N_bit_tb;

architecture Behavioral of counter_N_bit_tb is

  -- Component Declaration for the Unit Under Test (UUT)
  component counter_N_bit
    generic (Data_Width : natural := 8);
    port (
      clk   : in  std_logic;
      res   : in  std_logic;
      CE    : in  std_logic;
      Q     : out std_logic_vector(Data_Width-1 downto 0);
      TC    : out std_logic
    );
  end component;

  -- Constants
  constant Data_Width : natural := 4;

  -- Inputs
  signal clk  : std_logic := '0';
  signal res  : std_logic := '0';
  signal CE   : std_logic := '0';

  -- Outputs
  signal Q    : std_logic_vector(Data_Width-1 downto 0);
  signal TC   : std_logic;

  -- Clock period definitions
  constant clk_period : time := 20 ns;

begin

  -- Instantiate the Unit Under Test (UUT)
  uut: counter_N_bit
  generic map (Data_Width => Data_Width)
  port map (
    clk   => clk,
    res   => res,
    CE    => CE,
    Q     => Q,
    TC    => TC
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
    wait for clk_period*2;

    CE <= '1';
    wait for clk_period*10;

    CE <= '0';
    wait for clk_period*5;

    CE <= '1';
    wait for clk_period*53;

    CE <= '0';
    wait for clk_period*3;

    CE <= '1';
    wait for clk_period*3;

    wait;
  end process;

end Behavioral;


