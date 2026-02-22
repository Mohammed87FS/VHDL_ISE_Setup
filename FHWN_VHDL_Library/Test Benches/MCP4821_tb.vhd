----------------------------------------------------------------------------------
-- Company:         FH Wiener Neustadt
-- Engineer:        HFK
--
-- Create Date:     2020
-- Design Name:
-- Module Name:     MCP4821_tb
-- Project Name:
-- Target Device:
-- Tool versions:
-- Description:
--
-- VHDL Test Bench Created by ISE for module: MCP4821
--
-- Dependencies:
--
-- Revision:
-- Revision 0.01 - File Created
-- Revision 1.00 - MCP4821 tested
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

entity MCP4821_tb is
end    MCP4821_tb;

architecture Behavioral of MCP4821_tb is

  -- Component Declaration for the Unit Under Test (UUT)
  component MCP4821
    generic (
      Clk_Divisor: integer := 50;
      Control: std_logic_vector(3 downto 0) := "0011"
    );
    port (
      clk         : in  std_logic;
      res         : in  std_logic;
      Data        : in  std_logic_vector(11 downto 0);
      Start_Conv  : in  std_logic;
      DAC_ready   : out std_logic;
      DAC_CS      : out std_logic;
      DAC_SCK     : out std_logic;
      DAC_SDI     : out std_logic
    );
  end component;

  -- Inputs
  signal clk        : std_logic := '0';
  signal res        : std_logic := '0';
  signal Data       : std_logic_vector(11 downto 0) := (others => '0');
  signal Start_Conv : std_logic := '0';

  -- Outputs
  signal DAC_ready  : std_logic;
  signal DAC_CS     : std_logic;
  signal DAC_SCK    : std_logic;
  signal DAC_SDI    : std_logic;

  -- Clock period definitions
  constant clk_period : time := 20 ns;    -- fclk=50MHz

begin

  -- Instantiate the Unit Under Test (UUT)
  uut: MCP4821
  generic map (
    Clk_Divisor => 50,    -- fdac=1MHz
    Control => "0011"
  )
  port map (
    clk         => clk,
    res         => res,
    Data        => Data,
    Start_Conv  => Start_Conv,
    DAC_ready   => DAC_ready,
    DAC_CS      => DAC_CS,
    DAC_SCK     => DAC_SCK,
    DAC_SDI     => DAC_SDI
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
    wait for clk_period*20;

    -- insert stimulus here
    Data <= "100101010000";
    Start_Conv <= '1';
    wait for clk_period*1;
    Start_Conv <= '0';
    wait for clk_period*999;

    Data <= "011001100110";
    Start_Conv <= '1';
    wait for clk_period*1;
    Start_Conv <= '0';
    wait for clk_period*999;


    wait;
  end process;

end Behavioral;


