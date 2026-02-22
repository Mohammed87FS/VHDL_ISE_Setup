----------------------------------------------------------------------------------
-- Company:         FH Wiener Neustadt
-- Engineer:        HFK
--
-- Create Date:     2020
-- Design Name:
-- Module Name:     decoder_7_segment_tb
-- Project Name:
-- Target Device:
-- Tool versions:
-- Description:
--
-- VHDL Test Bench Created by ISE for module: decoder_7_segment
--
-- Dependencies:    none
--
-- Revision:
-- Revision 0.01 - File Created
-- Revision 1.00 - decoder_7_segment tested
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
-- use IEEE.NUMERIC_STD.all;

entity decoder_7_segment_tb is
end decoder_7_segment_tb;

architecture behavior of decoder_7_segment_tb is

  -- Component Declaration for the Unit Under Test (UUT)
  component decoder_7_segment
    port (
      EN    : in  std_logic;
      d     : in  std_logic_vector(3 downto 0);
      y     : out std_logic_vector(6 downto 0)
    );
  end component;

  -- Inputs
  signal EN   : std_logic;
  signal d    : std_logic_vector(3 downto 0);

  -- Outputs
  signal y    : std_logic_vector(6 downto 0);

  -- Clock period definitions
  constant clk_period : time := 10 ns;

begin

  -- Instantiate the Unit Under Test (UUT)
  uut: decoder_7_segment
  port map (
    EN  => EN,
    d   => d,
    y   => y
  );

--  -- Clock process definitions
--  clk_process: process
--  begin
--    clk <= '0';
--    wait for clk_period/2;
--    clk <= '1';
--    wait for clk_period/2;
--  end process;

  -- Stimulus process
  stim_proc: process
  begin
    -- hold reset state for 100 ns.
    wait for 100 ns;

    EN  <= '0';
    d   <= "0000";
    wait for clk_period*1;

    EN  <= '1';
    d   <= "0000";
    wait for clk_period*1;


    EN  <= '0';
    d   <= "0001";
    wait for clk_period*1;

    EN  <= '1';
    d   <= "0001";
    wait for clk_period*1;


    EN  <= '0';
    d   <= "0010";
    wait for clk_period*1;

    EN  <= '1';
    d   <= "0010";
    wait for clk_period*1;


    EN  <= '0';
    d   <= "0011";
    wait for clk_period*1;

    EN  <= '1';
    d   <= "0011";
    wait for clk_period*1;


    EN  <= '0';
    d   <= "0100";
    wait for clk_period*1;

    EN  <= '1';
    d   <= "0100";
    wait for clk_period*1;


    EN  <= '0';
    d   <= "0101";
    wait for clk_period*1;

    EN  <= '1';
    d   <= "0101";
    wait for clk_period*1;


    EN  <= '0';
    d   <= "0110";
    wait for clk_period*1;

    EN  <= '1';
    d   <= "0110";
    wait for clk_period*1;


    EN  <= '0';
    d   <= "0111";
    wait for clk_period*1;

    EN  <= '1';
    d   <= "0111";
    wait for clk_period*1;


    EN  <= '0';
    d   <= "1000";
    wait for clk_period*1;

    EN  <= '1';
    d   <= "1000";
    wait for clk_period*1;


    EN  <= '0';
    d   <= "1001";
    wait for clk_period*1;

    EN  <= '1';
    d   <= "1001";
    wait for clk_period*1;


    EN  <= '0';
    d   <= "1010";
    wait for clk_period*1;

    EN  <= '1';
    d   <= "1010";
    wait for clk_period*1;


    EN  <= '0';
    d   <= "1011";
    wait for clk_period*1;

    EN  <= '1';
    d   <= "1011";
    wait for clk_period*1;


    EN  <= '0';
    d   <= "1100";
    wait for clk_period*1;

    EN  <= '1';
    d   <= "1100";
    wait for clk_period*1;


    EN  <= '0';
    d   <= "1101";
    wait for clk_period*1;

    EN  <= '1';
    d   <= "1101";
    wait for clk_period*1;


    EN  <= '0';
    d   <= "1110";
    wait for clk_period*1;

    EN  <= '1';
    d   <= "1110";
    wait for clk_period*1;


    EN  <= '0';
    d   <= "1111";
    wait for clk_period*1;

    EN  <= '1';
    d   <= "1111";
    wait for clk_period*1;


    EN  <= '0';
    d   <= "0000";
    wait for clk_period*1;

    wait;
  end process;

end behavior;


