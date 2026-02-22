----------------------------------------------------------------------------------
-- Company:         FH Wiener Neustadt
-- Engineer:        HFK
--
-- Create Date:     2020
-- Design Name:
-- Module Name:     Read_Write_tb
-- Project Name:
-- Target Devices:
-- Tool versions:
-- Description:
--
-- Dependencies:
--
-- Revision:
-- Revision 0.01 - File Created
-- Revision 1.00 - File Tested
-- Additional Comments:
--
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.STD_LOGIC_ARITH.all;
use IEEE.STD_LOGIC_UNSIGNED.all;
--use IEEE.STD_LOGIC_SIGNED.all;
--use IEEE.STD_LOGIC_TEXTIO.all;

--library STD;
--use STD.TEXTIO.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Read_Write_tb is
end Read_Write_tb;

architecture Behavioral of Read_Write_tb is
  constant ReadFileName  : string  := "src/input_file.dat";
  constant WriteFileName : string  := "src/output_file.dat";
  constant Data_Width     : natural := 12;
  constant Format        : string  := "uint";   -- int, uint implemented

  -- Component Declaration for the Unit Under Test (UUT)
  component Read_from_File
    generic (
      FileName  : string  := "src/input_file.dat";
      Data_Width : natural := 16;
      Format    : string  := "int"    -- int, uint implemented
    );
    port (
      clk       : in  std_logic;
      FileOpen  : in  std_logic;
      RD        : in  std_logic;
      EOF       : out std_logic;
      Data      : out std_logic_vector(Data_Width-1 downto 0)
    );
  end component;

  component Write_to_File
  generic (
      FileName  : string  := "src/output_file.dat";
      Data_Width : natural := 16;
      Format    : string  := "int"    -- int, uint implemented
    );
    port (
      clk       : in std_logic;
      FileOpen  : in std_logic;
      WR        : in std_logic;
      Data      : in std_logic_vector(Data_Width-1 downto 0)
    );
  end component;

  -- Inputs
  signal clk      : std_logic := '0';
  signal FileOpen : std_logic := '0';
  signal RD       : std_logic := '0';
  signal WR       : std_logic := '0';

  -- Outputs
  signal EOF      : std_logic;

  -- Internal
  signal Data     : std_logic_vector(Data_Width-1 downto 0);

   -- Clock period definitions
  constant clk_period : time := 10 us;    -- 100kHz

begin
  uut1: Read_from_File
  generic map (
    FileName  => ReadFileName,
    Data_Width => Data_Width,
    Format    => Format
  )
  port map (
    clk      => clk,
    FileOpen => FileOpen,
    RD       => RD,
    EOF      => EOF,
    Data     => Data
  );

  uut2: Write_to_File
  generic map (
    FileName  => WriteFileName,
    Data_Width => Data_Width,
    Format    => Format
  )
  port map (
    clk       => clk,
    FileOpen  => FileOpen,
    WR        => WR,
    Data      => Data
  );

  -- Clock process definitions
  clk_process : process
  begin
    clk <= '0';
    wait for clk_period/2;
    clk <= '1';
    wait for clk_period/2;
  end process;

  stim : process
  begin
    -- hold reset state for 100 ns.
    wait for 100 ns;

    -- insert stimulus here
    FileOpen <= '1';
    wait for clk_period*2;

    RD <= '1';
    wait for clk_period*1;
--    RD <= '0';
--    wait for clk_period*1;

    while EOF = '0' loop
      RD <= '1';
      WR <= '1';
      wait for clk_period*1;
--      RD <= '0';
--      WR <= '0';
--      wait for clk_period*2;
    end loop;

    RD <= '0';
--    WR <= '1';
--    wait for clk_period*1;
    WR<= '0';
    wait for clk_period*1;

    wait for clk_period*5;
    FileOpen <= '0';
    wait for clk_period*1;

    wait;

  end process;

end Behavioral;


