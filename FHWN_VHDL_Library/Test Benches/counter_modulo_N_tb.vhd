----------------------------------------------------------------------------------
-- Company:         FH Wiener Neustadt
-- Engineer:        HFK
--
-- Create Date:     2020
-- Design Name:
-- Module Name:     counter_modulo_N_tb
-- Project Name:
-- Target Device:
-- Tool versions:
-- Description:
--
-- VHDL Test Bench Created by ISE for module: counter_modulo_N
--
-- Dependencies:
--
-- Revision:
-- Revision 0.01 - File Created
-- Revision 1.00 - counter_modulo_N tested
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
-- use IEEE.NUMERIC_STD.all;

entity counter_modulo_N_tb is
end    counter_modulo_N_tb;

architecture Behavioral of counter_modulo_N_tb is

  -- Component Declaration for the Unit Under Test (UUT)
  component counter_modulo_N
    port (
      clk     : in  std_logic;
      res     : in  std_logic;
      CE      : in  std_logic;
      CNTmax  : in  std_logic_vector(3 downto 0);
      Q       : out std_logic_vector(3 downto 0);
      TC      : out std_logic
    );
  end component;

  -- Inputs
  signal clk    : std_logic := '0';
  signal res    : std_logic := '0';
  signal CE     : std_logic := '0';
  signal CNTmax : std_logic_vector(3 downto 0);

  -- Outputs
  signal Q    : std_logic_vector(3 downto 0);
  signal TC   : std_logic;

   -- Clock period definitions
  constant clk_period : time := 20 ns;    -- fclk=50MHz

begin

  -- Instantiate the Unit Under Test (UUT)
  uut: counter_modulo_N
  port map (
    clk     => clk,
    res     => res,
    CE      => CE,
    CNTmax  => CNTmax,
    Q       => Q,
    TC      => TC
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
    wait for clk_period*10;
    res <= '0';
    wait for clk_period*1;

        -- insert stimulus here
    CNTmax <= "0011";
    CE     <= '1';
    wait for clk_period*15;

    CE <= '0';
    wait for clk_period*1;
    CE <= '1';
    wait for clk_period*10;

    res <= '1';
    wait for clk_period*3;
    res <= '0';
    wait for clk_period*10;


    wait;
  end process;

end Behavioral;


