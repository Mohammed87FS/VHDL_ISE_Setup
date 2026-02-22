----------------------------------------------------------------------------------
-- Company:         FH Wiener Neustadt
-- Engineer:        HFK
--
-- Create Date:     2020
-- Design Name:
-- Module Name:     MCP4821_Model_File_tb
-- Project Name:
-- Target Device:
-- Tool versions:
-- Description:
--
-- VHDL Test Bench Created by ISE for module: MCP4821_Model
--
-- Dependencies:
--
-- Revision:
-- Revision 0.01 - File Created
-- Revision 1.00 - MCP4821_Model tested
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

entity MCP4821_Model_File_tb is
end    MCP4821_Model_File_tb;

architecture Behavioral of MCP4821_Model_File_tb is
  constant ReadFileName  : string  := "src/input_file.dat";
  constant WriteFileName : string  := "src/output_file.dat";
  constant Data_Width     : natural := 12;

  -- Component Declaration for the Unit Under Test (UUT)
  component MCP4821_Model
    generic (
      Vdd: real := 3.3
    );
    port (
      CS    : in  std_logic;
      SCK   : in  std_logic;
      SDI   : in  std_logic;
      Vout  : out real
    );
  end component;

  -- Signal Declaration for the Test Bench
  -- Inputs
  signal clk        : std_logic := '0';
  signal res        : std_logic := '0';
  signal FileOpen   : std_logic := '0';
  signal RD         : std_logic := '0';
  signal Start_Conv : std_logic := '0';
  signal WR         : std_logic := '0';

  -- Internal
  signal DataRead   : std_logic_vector(11 downto 0);
  signal DAC_CS     : std_logic;
  signal DAC_SCK    : std_logic;
  signal DAC_SDI    : std_logic;
  signal Vout       : real;

  -- Outputs
  signal EOF        : std_logic;
  signal DAC_ready  : std_logic;

  -- Clock period definitions
  constant clk_period : time := 125 ns;    -- fclk=8MHz

begin

  -- Instantiate the Unit Under Test (UUT)
  U1: Read_from_File
  generic map (
    FileName  => ReadFileName,
    Data_Width => 12,
    Format    => "uint"    -- int, uint implemented
  )
  port map (
    clk      => clk,
    FileOpen => FileOpen,
    RD       => RD,
    EOF      => EOF,
    Data     => DataRead
  );

  U2: MCP4821
  generic map (
    Clk_Divisor => 4,     -- fdac=2MHz
    Control => "0011"
  )
  port map (
    clk         => clk,
    res         => res,
    Data        => DataRead,
    Start_Conv  => Start_Conv,
    DAC_ready   => DAC_ready,
    DAC_CS      => DAC_CS,
    DAC_SCK     => DAC_SCK,
    DAC_SDI     => DAC_SDI
  );

  U3: MCP4821_Model
  generic map (
    Vdd     => 3.3
  )
  port map (
    CS      => DAC_CS,
    SCK     => DAC_SCK,
    SDI     => DAC_SDI,
    Vout    => Vout
  );

  U4: Write_to_File_real
  generic map (
    FileName  => WriteFileName
  )
  port map (
    clk       => clk,
    FileOpen  => FileOpen,
    WR        => WR,
    Data      => Vout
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


