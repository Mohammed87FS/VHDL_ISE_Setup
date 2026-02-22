----------------------------------------------------------------------------------
-- Company:         FH Wiener Neustadt
-- Engineer:        HFK
--
-- Create Date:     2020
-- Design Name:
-- Module Name:     Write_to_File_tb
-- Project Name:
-- Target Devices:
-- Tool versions:
-- Description:
--
-- Dependencies:
--
-- Revision:
-- Revision 0.01 - File Created
-- Revision 1.00 - Write_to_File tested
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

entity Write_to_File_tb is
end Write_to_File_tb;

architecture Behavioral of Write_to_File_tb is
  constant WriteFileName : string  := "src/output_file.dat";
  constant Data_Width     : natural := 16;

  -- Component Declaration for the Unit Under Test (UUT)
  component Write_to_File
  generic (
      FileName  : string  := "src/output_file.dat";
      Data_Width : natural := 16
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
  signal WR       : std_logic := '0';
  signal Data     : std_logic_vector(Data_Width-1 downto 0);

   -- Clock period definitions
  constant clk_period : time := 20 ns;    -- 50MHz

begin
  uut : Write_to_File
  generic map (
    FileName  => WriteFileName,
    Data_Width => Data_Width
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
    FileOpen  <= '1';
    wait for clk_period;

    Data  <= "0000000000000001";        -- 1
    WR <= '1';
    wait for clk_period;

    Data  <= "0000000000000010";        -- 2
    wait for clk_period;

    Data  <= "0000000000000011";        -- 3
    wait for clk_period;

    Data  <= "1111111111111101";        -- -3
    wait for clk_period;

    Data  <= not "0000000000000011" + '1'; -- -3
    wait for clk_period;

    Data  <= x"0004";                   -- 4
    wait for clk_period;

    Data  <= x"fffc";                   -- -4
    wait for clk_period;

    Data  <= not x"0004" + '1';         -- -4
    wait for clk_period;

    Data  <= conv_std_logic_vector(5,Data_Width);
    wait for clk_period;

    Data  <= conv_std_logic_vector(-6,Data_Width);
    wait for clk_period;

    Data  <= conv_std_logic_vector(7,Data_Width);
    wait for clk_period;

    Data  <= conv_std_logic_vector(-8,Data_Width);
    wait for clk_period;

    WR <= '0';
    wait for clk_period;

    FileOpen <= '0';
    wait for clk_period;

    wait;

  end process;

end Behavioral;


