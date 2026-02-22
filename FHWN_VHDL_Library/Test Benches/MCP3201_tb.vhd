----------------------------------------------------------------------------------
-- Company:         FH Wiener Neustadt
-- Engineer:        HFK
--
-- Create Date:     2020
-- Design Name:
-- Module Name:     MCP3201_tb
-- Project Name:
-- Target Device:
-- Tool versions:
-- Description:
--
-- VHDL Test Bench Created by ISE for module: MCP3201
--
-- Dependencies:
--
-- Revision:
-- Revision 0.01 - File Created
-- Revision 1.00 - MCP3201 tested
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

entity MCP3201_tb is
end    MCP3201_tb;

architecture Behavioral of MCP3201_tb is

  -- Component Declaration for the Unit Under Test (UUT)
  component MCP3201
    generic (
      Clk_Divisor: integer := 50
    );
    port (
      clk         : in  std_logic;
      res         : in  std_logic;
      Start_Conv  : in  std_logic;
      Data        : out std_logic_vector(11 downto 0);
      ADC_DV      : out std_logic;
      ADC_CS      : out std_logic;
      ADC_SCK     : out std_logic;
      ADC_SDO     : in  std_logic
    );
  end component;

  -- Inputs
  signal clk        : std_logic := '0';
  signal res        : std_logic := '0';
  signal Start_Conv : std_logic := '0';
  signal ADC_SDO    : std_logic := 'Z';

  -- Outputs
  signal Data       : std_logic_vector(11 downto 0);
  signal ADC_DV     : std_logic;
  signal ADC_CS     : std_logic;
  signal ADC_SCK    : std_logic;

  -- Clock period definitions
  constant clk_period : time := 20 ns;    -- fclk=50MHz

begin

  -- Instantiate the Unit Under Test (UUT)
  uut: MCP3201
  generic map (
    Clk_Divisor => 50     -- fspi=1MHz
  )
  port map (
    clk         => clk,
    res         => res,
    Start_Conv  => Start_Conv,
    Data        => Data,
    ADC_DV      => ADC_DV,
    ADC_CS      => ADC_CS,
    ADC_SCK     => ADC_SCK,
    ADC_SDO     => ADC_SDO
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
    wait for clk_period*10;

    -- insert stimulus here
    Start_Conv <= '1';
    wait for clk_period*1;
    Start_Conv <= '0';
    wait for clk_period*100;

    ADC_SDO <= '0';   -- Start Bit
    wait for clk_period*50;

    ADC_SDO <= '1';   -- B11
    wait for clk_period*50;

    ADC_SDO <= '0';   -- B10
    wait for clk_period*50;

    ADC_SDO <= '0';   -- B9
    wait for clk_period*50;

    ADC_SDO <= '0';   -- B8
    wait for clk_period*50;

    ADC_SDO <= '0';   -- B7
    wait for clk_period*50;

    ADC_SDO <= '0';   -- B6
    wait for clk_period*50;

    ADC_SDO <= '0';   -- B5
    wait for clk_period*50;

    ADC_SDO <= '0';   -- B4
    wait for clk_period*50;

    ADC_SDO <= '0';   -- B3
    wait for clk_period*50;

    ADC_SDO <= '0';   -- B2
    wait for clk_period*50;

    ADC_SDO <= '0';   -- B1
    wait for clk_period*50;

    ADC_SDO <= '1';   -- B0
    wait for clk_period*50;

    ADC_SDO <= 'Z';   -- shut down
    wait for clk_period*300;



    Start_Conv <= '1';
    wait for clk_period*1;
    Start_Conv <= '0';
    wait for clk_period*100;

    ADC_SDO <= '0';   -- Start Bit
    wait for clk_period*50;

    ADC_SDO <= '1';   -- B11
    wait for clk_period*50;

    ADC_SDO <= '1';   -- B10
    wait for clk_period*50;

    ADC_SDO <= '0';   -- B9
    wait for clk_period*50;

    ADC_SDO <= '0';   -- B8
    wait for clk_period*50;

    ADC_SDO <= '0';   -- B7
    wait for clk_period*50;

    ADC_SDO <= '0';   -- B6
    wait for clk_period*50;

    ADC_SDO <= '0';   -- B5
    wait for clk_period*50;

    ADC_SDO <= '0';   -- B4
    wait for clk_period*50;

    ADC_SDO <= '0';   -- B3
    wait for clk_period*50;

    ADC_SDO <= '1';   -- B2
    wait for clk_period*50;

    ADC_SDO <= '1';   -- B1
    wait for clk_period*50;

    ADC_SDO <= '1';   -- B0
    wait for clk_period*50;

    ADC_SDO <= 'Z';   -- shut down
    wait for clk_period*300;


    wait;
  end process;

end Behavioral;


