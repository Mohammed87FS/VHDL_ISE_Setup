----------------------------------------------------------------------------------
-- Company:         FH Wiener Neustadt
-- Engineer:        HFK
--
-- Create Date:     2020
-- Design Name:
-- Module Name:     MCP3201_Model_File_tb
-- Project Name:
-- Target Device:
-- Tool versions:
-- Description:
--
-- VHDL Test Bench Created by ISE for module: MCP3201_Model
--
-- Dependencies:
--
-- Revision:
-- Revision 0.01 - File Created
-- Revision 1.00 - MCP3201_Model tested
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
use work.FHWN_package.all;
use work.My_package.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--USE ieee.numeric_std.ALL;

entity MCP3201_Model_File_tb is
end    MCP3201_Model_File_tb;

architecture Behavioral of MCP3201_Model_File_tb is
  constant ReadFileName  : string  := "src/input_file.dat";
  constant WriteFileName : string  := "src/output_file.dat";
  constant Data_Width     : natural := 12;

  -- Component Declaration for the Unit Under Test (UUT)
  component MCP3201_Model
    generic (
      Vref  : real := 3.3
    );
    port (
      Vin   : in  real;
      CS    : in  std_logic;
      CLK   : in  std_logic;
      Dout  : out std_logic
    );
  end component;

  -- Inputs
  signal clk        : std_logic := '0';
  signal res        : std_logic := '0';
  signal FileOpen   : std_logic := '0';
  signal Start_Conv : std_logic := '0';

  -- Internal
  signal RD         : std_logic := '0';
  signal Vin        : real;
  signal ADC_CS     : std_logic;
  signal ADC_SCK    : std_logic;
  signal ADC_SDO    : std_logic;
  signal ADC_Data   : std_logic_vector(11 downto 0);
  signal WR         : std_logic := '0';

  -- Outputs
  signal ADC_DV     : std_logic;
  signal EOF        : std_logic;

  -- Clock period definitions
  constant clk_period : time := 125 ns;    -- fclk=8MHz

begin

  -- Instantiate the Unit Under Test (UUT)
  U1: Read_from_File_real
  generic map (
    FileName  => ReadFileName
  )
  port map (
    clk      => clk,
    FileOpen => FileOpen,
    RD       => RD,
    EOF      => EOF,
    Data     => Vin
  );

  U2: MCP3201_Model
  generic map (
    Vref  => 3.3
  )
  port map (
    Vin   => Vin,
    CS    => ADC_CS,
    CLK   => ADC_SCK,
    Dout  => ADC_SDO
  );

  U3: MCP3201
  generic map (
    Clk_Divisor => 4     -- fspi=2MHz
  )
  port map (
    clk         => clk,
    res         => res,
    Start_Conv  => Start_Conv,
    Data        => ADC_Data,
    ADC_DV      => ADC_DV,
    ADC_CS      => ADC_CS,
    ADC_SCK     => ADC_SCK,
    ADC_SDO     => ADC_SDO
  );

  U4: Write_to_File
  generic map (
    FileName  => WriteFileName,
    Data_Width => Data_Width,
    Format    => "uint"    -- int, uint implemented
  )
  port map (
    clk       => clk,
    FileOpen  => FileOpen,
    WR        => WR,
    Data      => ADC_Data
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
    wait for clk_period*100;

    -- insert stimulus here
    FileOpen <= '1';
    wait for clk_period*2;

    while EOF = '0' loop

      RD <= '1';
      wait for clk_period*1;

      RD <= '0';

      if EOF = '0' then
        Start_Conv <= '1';
        wait for clk_period*1;

        Start_Conv <= '0';
        wait for clk_period*80;

        WR <= '1';
        wait for clk_period*1;

        WR <= '0';
        wait for clk_period*1;

      end if;

    end loop;

    wait for clk_period*500;
    FileOpen <= '0';
    wait for clk_period*1;

    wait;
  end process;

end Behavioral;


